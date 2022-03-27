From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add/fix darwin support for various virt-manager dependencies
Date: Sun, 27 Mar 2022 09:12:32 +0000
Message-ID: <152348.rc835876623@nixpkgs.nixlore.dev>
In-Reply-To: <152348.patch.e2c5e2739677@nixpkgs.nixlore.dev>
References: <152348@nixpkgs.nixlore.dev> <152348.patch.e2c5e2739677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152348#discussion_r835876623
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vte/default.nix b/pkgs/development/libraries/vte/default.nix
> @@ -45,6 +45,12 @@ stdenv.mkDerivation rec {
>        url = "https://git.alpinelinux.org/aports/plain/community/vte3/fix-W_EXITCODE.patch?id=4d35c076ce77bfac7655f60c4c3e4c86933ab7dd";
>        sha256 = "FkVyhsM0mRUzZmS2Gh172oqwcfXv6PyD6IEgjBhy2uU=";
>      })
> +  ] ++ lib.optionals stdenv.isDarwin [

```suggestion
```
