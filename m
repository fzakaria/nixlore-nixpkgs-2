From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] writeShellApplication: init
Date: Fri, 05 Nov 2021 17:21:30 +0000
Message-ID: <141400.rc743848013@nixpkgs.nixlore.dev>
In-Reply-To: <141400.rc728448572@nixpkgs.nixlore.dev>
References: <141400@nixpkgs.nixlore.dev> <141400.rc728448572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141400#discussion_r743848013
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/trivial-builders.chapter.md b/doc/builders/trivial-builders.chapter.md
> @@ -47,6 +47,28 @@ These functions write `text` to the Nix store. This is useful for creating scrip
>  
>  Many more commands wrap `writeTextFile` including `writeText`, `writeTextDir`, `writeScript`, and `writeScriptBin`. These are convenience functions over `writeTextFile`.
>  
> +## `writeShellApplication` {#trivial-builder-writeShellApplication}

writeShellScriptBinPath is how I call it in my overlays, but the current one seems better
