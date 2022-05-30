From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] automoc4: remove
Date: Mon, 30 May 2022 13:41:22 +0000
Message-ID: <175214.rc884844528@nixpkgs.nixlore.dev>
In-Reply-To: <175214.rc884197193@nixpkgs.nixlore.dev>
References: <175214@nixpkgs.nixlore.dev> <175214.rc884197193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175214#discussion_r884844528
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14916,8 +14916,6 @@ with pkgs;
>  
>    automake116x = callPackage ../development/tools/misc/automake/automake-1.16.x.nix { };
>  
> -  automoc4 = callPackage ../development/tools/misc/automoc4 { };
> -

> Sometimes people create flakes and overlays around Nixpkgs

I co-created projects like https://github.com/helsinki-systems/bbb4nix do you really think I don't know this?

> And the same applies if someone tries to put this package back on Nixpkgs, whether directly or as a dependency of some obscure package (sometimes inadvertently - as it happened with myself).

I'd veto that and enforce that, if necessary, if it comes to this package. It's old and long dead and depends on qt4, which has been EOL since the end of 2015.
