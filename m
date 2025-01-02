From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Provide NixOS module option to enable the paperless exporter.
Date: Thu, 02 Jan 2025 12:39:01 +0000
Message-ID: <242084.rc1900838839@nixpkgs.nixlore.dev>
In-Reply-To: <242084.rc1320839958@nixpkgs.nixlore.dev>
References: <242084@nixpkgs.nixlore.dev> <242084.rc1320839958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242084#discussion_r1900838839
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -261,6 +261,9 @@ The module update takes care of the new config syntax and the data itself (user
>  
>  - The `cawbird` package is dropped from nixpkgs, as it got broken by the Twitter API closing down and has been abandoned upstream.
>  
> +- The paperless module now has options to automatically create regular
> +  backups using the integrated document exporter.

Thanks, I rebased my PR and will adapt the "backup" -> "export" nomenclature.
