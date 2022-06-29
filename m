From: "cmm" <cmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] deadbeef 1.8.4 -> 1.9.1
Date: Wed, 29 Jun 2022 15:09:23 +0000
Message-ID: <173484.rc910053248@nixpkgs.nixlore.dev>
In-Reply-To: <173484.rc909513293@nixpkgs.nixlore.dev>
References: <173484@nixpkgs.nixlore.dev> <173484.rc909513293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173484#discussion_r910053248
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/deadbeef/default.nix b/pkgs/applications/audio/deadbeef/default.nix
> @@ -36,18 +37,21 @@
>  
>  assert gtk2Support || gtk3Support;
>  
> -stdenv.mkDerivation rec {
> +let
> +  version = "1.9.1";

I wonder if the supposed magical unicorn user who actually sets any of those options to non-default values actually exists, because this package would surely stand being more opinionated and less complicated.  Oh well.
