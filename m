From: "jakefwoods" <jakefwoods@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Support virtual Nintendo Switch Pro controllers in joycond
Date: Sat, 02 Oct 2021 04:28:34 +0000
Message-ID: <139502.rc720624356@nixpkgs.nixlore.dev>
In-Reply-To: <139502@nixpkgs.nixlore.dev>
References: <139502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139502#discussion_r720624356
X-GitHub-Login: jakefwoods
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/hid-nintendo/default.nix b/pkgs/os-specific/linux/hid-nintendo/default.nix
> @@ -2,13 +2,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "hid-nintendo";
> -  version = "3.1";
> +  version = "3.2";

Technically we don't need to bump this version, but since I'm in here I figured why not?
