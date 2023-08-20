From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] miru: init at 3.11.6
Date: Sun, 20 Aug 2023 18:04:00 +0000
Message-ID: <238429.rc1299415472@nixpkgs.nixlore.dev>
In-Reply-To: <238429.patch.0259a10d7724@nixpkgs.nixlore.dev>
References: <238429@nixpkgs.nixlore.dev> <238429.patch.0259a10d7724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238429#discussion_r1299415472
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/miru/default.nix b/pkgs/applications/video/miru/default.nix
> @@ -5,7 +5,7 @@ appimageTools.wrapType2 rec {
>    version = "3.11.6";
>  
>    src = fetchurl {
> -    url = "${homepage}/releases/download/v${version}/${filename}";
> +    url = "${homepage}/releases/download/v${version}/linux-Miru-${version}.AppImage";
>      hash = "0abc03c5a8cf9557309d054d2281b4267951f5d929c8ee11d4f015ed335ef2f2";

```suggestion
    hash = "sha256-CrwDxajPlVcwnQVNIoG0JnlR9dkpyO4R1PAV7TNe8vI=";
```

I don't know where you got your hash from but when I'm downloading it I get the one above. You also need to specify the hash type with `sha256-`
