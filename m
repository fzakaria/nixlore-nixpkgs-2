From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] amber: init at 0.1.1
Date: Sat, 18 Sep 2021 20:33:31 +0000
Message-ID: <138159.c922369814@nixpkgs.nixlore.dev>
In-Reply-To: <138159@nixpkgs.nixlore.dev>
References: <138159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138159#issuecomment-922369814
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin build failed, i think you need `CoreFoundation` and `Security` in `buildInputs`, inherited from `darwin.apple_sdk.frameworks` inside `all-packages.nix`
