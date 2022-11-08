From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] wxGTK30-gtk2: migrate most packages to wxGTK{32,30-gtk3}
Date: Tue, 08 Nov 2022 23:46:13 +0000
Message-ID: <198552.rc1017231348@nixpkgs.nixlore.dev>
In-Reply-To: <198552.patch.faa599ced679@nixpkgs.nixlore.dev>
References: <198552@nixpkgs.nixlore.dev> <198552.patch.faa599ced679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198552#discussion_r1017231348
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/spring/default.nix b/pkgs/games/spring/default.nix
> @@ -1,7 +1,31 @@
> [...]
> +, libGL
> +, asciidoc
> +, docbook_xsl
> +, docbook_xsl_ns
> +, curl
> +, makeWrapper
> +, jdk ? null
> +, python ? null

```suggestion
, jdk
, python
```
