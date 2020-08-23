From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_harfbuzz:_2.6.7_=E2=86=92_2.7.1?=
Date: Sun, 23 Aug 2020 19:07:40 +0000
Message-ID: <96105.rc475253917@nixpkgs.nixlore.dev>
In-Reply-To: <96105.patch.820b5f1c2abe@nixpkgs.nixlore.dev>
References: <96105@nixpkgs.nixlore.dev> <96105.patch.820b5f1c2abe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96105#discussion_r475253917
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/harfbuzz/default.nix b/pkgs/development/libraries/harfbuzz/default.nix
> @@ -1,28 +1,33 @@
> [...]
> +, python3
>  }:
>  
>  let
> -  version = "2.6.7";
> +  version = "2.7.1";
>    inherit (stdenv.lib) optional optionals optionalString;
> +  boolMesonFlag = opt: b:

`enabled` and `disabled` are not of `bool` type but of `feature` type in Meson.
