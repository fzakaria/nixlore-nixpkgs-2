From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/agate: init
Date: Fri, 29 Oct 2021 10:16:33 +0000
Message-ID: <141650.rc739112238@nixpkgs.nixlore.dev>
In-Reply-To: <141650.r792867852@nixpkgs.nixlore.dev>
References: <141650@nixpkgs.nixlore.dev> <141650.r792867852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141650#discussion_r739112238
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
> @@ -116,6 +116,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - [seafile](https://www.seafile.com/en/home/), an open source file syncing & sharing software. Available as [services.seafile](options.html#opt-services.seafile.enable).
>  
> +- [agate](https://github.com/mbrubeck/agate), a very simple server for the Gemini hypertext protocol. Available as [services.agate](#opt-services.agate.enable).

I copied from the multipath line but should this actually be `#opt-services.agate.enable` -> `options.html#opt-services.agate.enable`

I'll fix this when I fix the conflicts
