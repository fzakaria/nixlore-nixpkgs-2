From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: cleanup some unused bindings
Date: Mon, 19 Dec 2022 17:03:37 +0000
Message-ID: <206773.rc1052438077@nixpkgs.nixlore.dev>
In-Reply-To: <206773.patch.50e0012f9d57@nixpkgs.nixlore.dev>
References: <206773@nixpkgs.nixlore.dev> <206773.patch.50e0012f9d57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206773#discussion_r1052438077
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/default.nix b/nixos/doc/manual/default.nix
> @@ -48,7 +48,6 @@ let
>        };
>      in buildPackages.nixosOptionsDoc {
>        inherit (eval) options;
> -      inherit (revision);

that looks more like a typo that was supposed to be `inherit revision;`
