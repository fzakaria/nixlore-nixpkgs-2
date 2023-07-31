From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xcodes: build from source
Date: Mon, 31 Jul 2023 18:31:08 +0000
Message-ID: <245205.rc1279722423@nixpkgs.nixlore.dev>
In-Reply-To: <245205.patch.9aafa9b258a6@nixpkgs.nixlore.dev>
References: <245205@nixpkgs.nixlore.dev> <245205.patch.9aafa9b258a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245205#discussion_r1279722423
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk-11.0/libcompression.nix b/pkgs/os-specific/darwin/apple-sdk-11.0/libcompression.nix
> @@ -0,0 +1,20 @@
> +{ stdenvNoCC, buildPackages, MacOSX-SDK }:
> +
> +let self = stdenvNoCC.mkDerivation {
> +  pname = "libcompression";

Oh, I think this is probably a better solution than https://github.com/NixOS/nixpkgs/pull/230390/files#diff-3e4b9f931538d331c1402357df553700a107e167d0a6197a53e6c85e3e42aa03R252

I can fix my PR after this one is merged. :)
