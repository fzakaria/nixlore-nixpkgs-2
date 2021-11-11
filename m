From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcre2: ftp.pcre.org looks defunct
Date: Thu, 11 Nov 2021 21:11:08 +0000
Message-ID: <145546.rc747819465@nixpkgs.nixlore.dev>
In-Reply-To: <145546.patch.2570993c4a36@nixpkgs.nixlore.dev>
References: <145546@nixpkgs.nixlore.dev> <145546.patch.2570993c4a36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145546#discussion_r747819465
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pcre2/default.nix b/pkgs/development/libraries/pcre2/default.nix
> @@ -7,7 +7,7 @@ stdenv.mkDerivation rec {
>    pname = "pcre2";
>    version = "10.37";
>    src = fetchurl {
> -    url = "https://ftp.pcre.org/pub/pcre/${pname}-${version}.tar.bz2";
> +    url = "https://github.com/PhilipHazel/${pname}/releases/download/${pname}-${version}/${pname}-${version}.tar.bz2";

```suggestion
    url = "https://github.com/PhilipHazel/pcre2/releases/download/pcre2-${version}/pcre2-${version}.tar.bz2";
```
