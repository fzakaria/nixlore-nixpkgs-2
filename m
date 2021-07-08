From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apksigcopier: 1.0.0 -> 1.0.1
Date: Thu, 08 Jul 2021 10:49:47 +0000
Message-ID: <129627.rc666083850@nixpkgs.nixlore.dev>
In-Reply-To: <129627.patch.5114f00db09d@nixpkgs.nixlore.dev>
References: <129627@nixpkgs.nixlore.dev> <129627.patch.5114f00db09d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129627#discussion_r666083850
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/apksigcopier/default.nix b/pkgs/development/tools/apksigcopier/default.nix
> @@ -42,12 +42,12 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> -      apksigcopier is a tool for copying APK signatures from a signed APK
> -      to an unsigned one (in order to verify reproducible builds).  It can
> -      also be used to compare two APKs with different signatures.  Its
> -      command-line tool offers four operations:
> +      apksigcopier is a tool for copying android APK signatures from a
> +      signed APK to an unsigned one (in order to verify reproducible
> +      builds).  It can also be used to compare two APKs with different
> +      signatures.  Its command-line tool offers four operations:

```suggestion
      apksigcopier is a tool for copying android APK signatures from a signed APK to an unsigned one (in order to verify reproducible builds).
      It can also be used to compare two APKs with different signatures. Its command-line tool offers four operations:
```
