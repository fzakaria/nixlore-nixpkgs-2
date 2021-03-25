From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] Python: be explicit on whether it is python2 or python3 that is used
Date: Thu, 25 Mar 2021 19:10:54 +0000
Message-ID: <117593.rc601771316@nixpkgs.nixlore.dev>
In-Reply-To: <117593.patch.d8ed6258b463@nixpkgs.nixlore.dev>
References: <117593@nixpkgs.nixlore.dev> <117593.patch.d8ed6258b463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117593#discussion_r601771316
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gup/default.nix b/pkgs/development/tools/build-managers/gup/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, fetchFromGitHub, nix-update-source, lib, python
> +{ stdenv, fetchFromGitHub, nix-update-source, lib, python3
>  , which, runtimeShell, pychecker ? null }:

```suggestion
, which, runtimeShell, pychecker }:
```
