From: "obfusk" <obfusk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apksigcopier: 1.0.0 -> 1.0.1
Date: Thu, 08 Jul 2021 10:29:16 +0000
Message-ID: <129627.rc666070551@nixpkgs.nixlore.dev>
In-Reply-To: <129627.rc666062801@nixpkgs.nixlore.dev>
References: <129627@nixpkgs.nixlore.dev> <129627.rc666062801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129627#discussion_r666070551
X-GitHub-Login: obfusk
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

I can change it if you really want me to, but I prefer to use two spaces after a full stop.

(of course it won't matter for e.g. HTML, it is common in e.g. terminal-based environments where it does render as 2 spaces)
