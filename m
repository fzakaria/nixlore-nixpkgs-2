From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] lxqt: 0.16.0 -> 0.17.0
Date: Fri, 16 Apr 2021 22:40:41 +0000
Message-ID: <119577.rc615154716@nixpkgs.nixlore.dev>
In-Reply-To: <119577.rc614458536@nixpkgs.nixlore.dev>
References: <119577@nixpkgs.nixlore.dev> <119577.rc614458536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119577#discussion_r615154716
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lxqt/obconf-qt/default.nix b/pkgs/desktops/lxqt/obconf-qt/default.nix
> @@ -11,6 +11,7 @@
>  , lxqt-build-tools
>  , openbox
>  , lxqtUpdateScript
> +, perl
>  }:
>  
>  mkDerivation rec {

Yeah, thats cleaner than adding it for every package. Can we maybe define the perl location or patch the shebang instead?
