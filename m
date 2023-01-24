From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jazz2: init at 1.8.0
Date: Tue, 24 Jan 2023 20:19:17 +0000
Message-ID: <212426.c1402579360@nixpkgs.nixlore.dev>
In-Reply-To: <212426@nixpkgs.nixlore.dev>
References: <212426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212426#issuecomment-1402579360
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be ready for review. It now loads assets from `/run/current-system` so it won't "just work" with Nix installed on other distros/macOS. In the future I'll try to spin up a macOS VM and try to get it working with nix-darwin because it apparently creates `/run/current-system` :)

If someone knows a better way without using `/run/current-system` then please tell me.
