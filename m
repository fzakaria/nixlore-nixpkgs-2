From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdwarf_0_4: init at 0.4.0
Date: Fri, 20 May 2022 09:57:57 +0000
Message-ID: <170927.rc877967375@nixpkgs.nixlore.dev>
In-Reply-To: <170927@nixpkgs.nixlore.dev>
References: <170927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170927#discussion_r877967375
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
> @@ -845,6 +845,10 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - The `vscode-extensions.ionide.ionide-fsharp` package has been updated to 6.0.0 and now requires .NET 6.0.
>  
> +- The `libdwarf_0_4` package has been added:
> +  - Including `libdwarf` and `dwarfdump` 0.4.0
> +  - Supporting all unix platforms

I don't think that is worth an announcement. People not explicitly developing for libdwarf do not care about this and it is also not a breaking change.
