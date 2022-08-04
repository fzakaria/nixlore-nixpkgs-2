From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jaxlib: fix darwin build
Date: Thu, 04 Aug 2022 00:00:07 +0000
Message-ID: <184395.c1204596080@nixpkgs.nixlore.dev>
In-Reply-To: <184395@nixpkgs.nixlore.dev>
References: <184395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184395#issuecomment-1204596080
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah no I remembered it wrong, it was because it can't find a `darwin_arm64` toolchain: https://logs.nix.ci/?attempt_id=4a181b56-e474-4456-8ac7-47daf859ad27&key=nixos%2Fnixpkgs.184395, probably something to do with the different ways M1 identifies itself, I think I've hit it before. Sorry I didn't want to look more into `aarch64-darwin` because mine is a 13", so the builds take forever.
