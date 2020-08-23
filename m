From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] printrun: 1.6.0 -> 2.0.0rc5
Date: Sun, 23 Aug 2020 07:39:32 +0000
Message-ID: <90272.rc475185307@nixpkgs.nixlore.dev>
In-Reply-To: <90272.rc475079273@nixpkgs.nixlore.dev>
References: <90272@nixpkgs.nixlore.dev> <90272.rc475079273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90272#discussion_r475185307
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/printrun/default.nix b/pkgs/applications/misc/printrun/default.nix
> @@ -1,17 +1,17 @@
> -{ stdenv, python27Packages, fetchFromGitHub }:
> +{ stdenv, python36Packages, fetchFromGitHub }:
>  
> -python27Packages.buildPythonApplication rec {
> -  name = "printrun-20150310";
> +python36Packages.buildPythonApplication rec {
> +  name = "printrun";

sadly afterwards I get the dbus-python error again :/
