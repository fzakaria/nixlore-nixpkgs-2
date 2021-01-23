From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tilp2: init at 1.18
Date: Sat, 23 Jan 2021 22:06:43 +0000
Message-ID: <101796.rc563205200@nixpkgs.nixlore.dev>
In-Reply-To: <101796.patch.e69bd781e4a9@nixpkgs.nixlore.dev>
References: <101796@nixpkgs.nixlore.dev> <101796.patch.e69bd781e4a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101796#discussion_r563205200
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libticalcs2/default.nix b/pkgs/development/libraries/libticalcs2/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  buildInputs = [
> +    glib
> +    libticonv
> +    libtifiles2
> +    libticables2
> +    lzma
> +    bzip2
> +  ] ++ stdenv.lib.optionals stdenv.isLinux [

```suggestion
  ] ++ lib.optionals stdenv.isLinux [
```
