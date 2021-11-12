From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knockknock: enable on darwin
Date: Fri, 12 Nov 2021 22:57:15 +0000
Message-ID: <145469.rc748630318@nixpkgs.nixlore.dev>
In-Reply-To: <145469.rc747896323@nixpkgs.nixlore.dev>
References: <145469@nixpkgs.nixlore.dev> <145469.rc747896323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145469#discussion_r748630318
X-GitHub-Login: thiagokokada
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

I don't think this is a good idea since this project doesn't have tests.
