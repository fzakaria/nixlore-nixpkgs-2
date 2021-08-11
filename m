From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tabnine: 3.5.15 -> 3.5.37
Date: Wed, 11 Aug 2021 16:25:47 +0000
Message-ID: <133197.rc686989281@nixpkgs.nixlore.dev>
In-Reply-To: <133197.rc686717404@nixpkgs.nixlore.dev>
References: <133197@nixpkgs.nixlore.dev> <133197.rc686717404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133197#discussion_r686989281
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/tabnine/default.nix b/pkgs/development/tools/tabnine/default.nix
> @@ -1,19 +1,20 @@
>  { stdenv, lib, fetchurl, unzip }:
>  
>  let
> -  version = "3.5.15";
> +  # You can check the latest version with `curl -sS https://update.tabnine.com/bundles/version`

I wasn't sure how to write one that would correctly update the fetcher for darwin and linux
