From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aseprite-unfree: 1.2.16.3 -> 1.2.40 and drop the free version
Date: Fri, 06 Jan 2023 15:17:01 +0000
Message-ID: <200202.rc1063521458@nixpkgs.nixlore.dev>
In-Reply-To: <200202.patch.7c2a459244b0@nixpkgs.nixlore.dev>
References: <200202@nixpkgs.nixlore.dev> <200202.patch.7c2a459244b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200202#discussion_r1063521458
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/aseprite/default.nix b/pkgs/applications/editors/aseprite/default.nix
> @@ -1,8 +1,7 @@
>  { stdenv, lib, callPackage, fetchFromGitHub, fetchpatch, cmake, ninja, pkg-config

```suggestion
{ stdenv, lib, callPackage, fetchFromGitHub, cmake, ninja, pkg-config
```
