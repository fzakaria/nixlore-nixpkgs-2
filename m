From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cfssl: 1.3.2 -> 1.4.1
Date: Wed, 29 Jul 2020 19:12:21 +0000
Message-ID: <94123.rc462527025@nixpkgs.nixlore.dev>
In-Reply-To: <94123.rc462423020@nixpkgs.nixlore.dev>
References: <94123@nixpkgs.nixlore.dev> <94123.rc462423020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94123#discussion_r462527025
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/go.rice/default.nix b/pkgs/tools/misc/go.rice/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  subPackages = [ "." "rice" ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/GeertJohan/go.rice";
> +    description = "A Go package that makes working with resources such as html, js, css, images, templates very easy.";
> +    license = licenses.bsd2;
> +    maintainers = with maintainers; [ blaggacao ];
> +    platforms = platforms.all;

For the sake of universal truth, I'll also remove from the cfssl.
