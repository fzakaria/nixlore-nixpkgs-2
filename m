From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Provide NixOS module option to enable the paperless exporter.
Date: Sun, 10 Sep 2023 18:11:31 +0000
Message-ID: <242084.rc1320839958@nixpkgs.nixlore.dev>
In-Reply-To: <242084.r1618876061@nixpkgs.nixlore.dev>
References: <242084@nixpkgs.nixlore.dev> <242084.r1618876061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242084#discussion_r1320839958
X-GitHub-Login: Atemu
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

Nit:

```suggestion
- The paperless module now has an option to for regular automatic export of documents data using the integrated document exporter.
```

Important to be specific about the export and backup terms.
