From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tilp2: init at 1.18
Date: Mon, 02 Nov 2020 20:53:28 +0000
Message-ID: <101796.rc516247688@nixpkgs.nixlore.dev>
In-Reply-To: <101796.patch.87d7a060c296@nixpkgs.nixlore.dev>
References: <101796@nixpkgs.nixlore.dev> <101796.patch.87d7a060c296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101796#discussion_r516247688
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libticables2/default.nix b/pkgs/development/libraries/libticables2/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  src = fetchurl {
> +    url = "mirror://sourceforge/tilp/${pname}-${version}.tar.bz2";
> +    sha256 = "08j5di0cgix9vcpdv7b8xhxdjkk9zz7fqfnv3l4apk3jdr8vcvqc";
> +  };
> +
> +  nativeBuildInputs = [
> +    autoreconfHook
> +    pkgconfig

```suggestion
    pkg-config
```
