From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] writeShellApplication: init
Date: Wed, 13 Oct 2021 21:08:12 +0000
Message-ID: <141400.rc728448572@nixpkgs.nixlore.dev>
In-Reply-To: <141400.patch.0e4f04b74c3e@nixpkgs.nixlore.dev>
References: <141400@nixpkgs.nixlore.dev> <141400.patch.0e4f04b74c3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141400#discussion_r728448572
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/trivial-builders.chapter.md b/doc/builders/trivial-builders.chapter.md
> @@ -47,6 +47,28 @@ These functions write `text` to the Nix store. This is useful for creating scrip
>  
>  Many more commands wrap `writeTextFile` including `writeText`, `writeTextDir`, `writeScript`, and `writeScriptBin`. These are convenience functions over `writeTextFile`.
>  
> +## `writeShellApplication` {#trivial-builder-writeShellApplication}

What makes this an "application" vs. improving the "script" implementation? This looks pretty nice, but I wouldn't describe any of my shell programs "applications", I think.
