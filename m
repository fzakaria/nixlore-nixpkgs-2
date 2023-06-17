From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codesign_allocate: use absolute path
Date: Sat, 17 Jun 2023 20:55:52 +0000
Message-ID: <238323.rc1233131648@nixpkgs.nixlore.dev>
In-Reply-To: <238323.patch.8e912feb2939@nixpkgs.nixlore.dev>
References: <238323@nixpkgs.nixlore.dev> <238323.patch.8e912feb2939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238323#discussion_r1233131648
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
> @@ -144,6 +144,18 @@ impure-cmds // appleSourcePackages // chooseLibs // {
>      '';
>    };

I renamed the original to `postLinkSignHookBootstrap` as this is only used inside bootstrapping. Should this be a public darwin package or should we move it somewhere private in darwin stdenv?
