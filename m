From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knockknock: enable on darwin
Date: Fri, 12 Nov 2021 22:50:25 +0000
Message-ID: <145469.rc748628204@nixpkgs.nixlore.dev>
In-Reply-To: <145469.rc747896323@nixpkgs.nixlore.dev>
References: <145469@nixpkgs.nixlore.dev> <145469.rc747896323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145469#discussion_r748628204
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/knockknock/default.nix b/pkgs/tools/security/knockknock/default.nix
> @@ -1,14 +1,13 @@
>  { lib, fetchFromGitHub, python2Packages, hping }:
> -let
> -  rev  = "bf14bbff";
> -in python2Packages.buildPythonApplication rec {
> -  pname = "knockknock-r";
> -  version = rev;
> +
> +python2Packages.buildPythonApplication rec {

Maybe we can just run the py 2 to 3 conversion script on it and it just works?
