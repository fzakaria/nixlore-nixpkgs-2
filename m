From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] printrun: 1.6.0 -> 2.0.0rc5
Date: Tue, 29 Dec 2020 03:06:33 +0000
Message-ID: <90272.rc549551606@nixpkgs.nixlore.dev>
In-Reply-To: <90272.patch.400213309ce3@nixpkgs.nixlore.dev>
References: <90272@nixpkgs.nixlore.dev> <90272.patch.400213309ce3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90272#discussion_r549551606
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/printrun/default.nix b/pkgs/applications/misc/printrun/default.nix
> @@ -1,17 +1,16 @@
> -{ stdenv, python27Packages, fetchFromGitHub }:
> +{ stdenv, python36Packages, fetchFromGitHub }:
>  
> -python27Packages.buildPythonApplication rec {
> -  name = "printrun-20150310";
> +python36Packages.buildPythonApplication rec {

```suggestion
python3Packages.buildPythonApplication rec {
```
