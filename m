From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] platformio: make multi-output
Date: Mon, 17 Apr 2023 04:09:01 +0000
Message-ID: <224175.c1510668311@nixpkgs.nixlore.dev>
In-Reply-To: <224175@nixpkgs.nixlore.dev>
References: <224175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224175#issuecomment-1510668311
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has hit `nixos-unstable`. It can be temporarily fixed by adding `platformio-core.udev + /99-platformio-udev.rules` to `services.udev.packages`.
