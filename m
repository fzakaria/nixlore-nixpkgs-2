From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openimageio2: 2.2.17.0 -> 2.4.6.1
Date: Tue, 27 Dec 2022 22:08:53 +0000
Message-ID: <208013.rc1057934715@nixpkgs.nixlore.dev>
In-Reply-To: <208013.patch.de947d81f3de@nixpkgs.nixlore.dev>
References: <208013@nixpkgs.nixlore.dev> <208013.patch.de947d81f3de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208013#discussion_r1057934715
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/openimageio/2.x.nix b/pkgs/applications/graphics/openimageio/2.x.nix
> @@ -16,13 +16,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "openimageio";
> -  version = "2.2.17.0";
> +  version = "2.4.6.0";

There is already a more recent tag, but it is not mentioned on the release page: https://github.com/OpenImageIO/oiio/tags

```suggestion
  version = "2.4.6.1";
```

(Don't forget to change the commit message and PR title accordingly.)
