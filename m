From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrow-cpp: 3.0.0 -> 4.0.0
Date: Tue, 27 Apr 2021 12:58:05 +0000
Message-ID: <120854.rc621182797@nixpkgs.nixlore.dev>
In-Reply-To: <120854.patch.2d9f3e32d9bd@nixpkgs.nixlore.dev>
References: <120854@nixpkgs.nixlore.dev> <120854.patch.2d9f3e32d9bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120854#discussion_r621182797
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
> @@ -1,6 +1,7 @@
>  { stdenv, lib, fetchurl, fetchFromGitHub, fetchpatch, fixDarwinDylibNames

```suggestion
{ stdenv, lib, fetchurl, fetchFromGitHub, fixDarwinDylibNames
```
