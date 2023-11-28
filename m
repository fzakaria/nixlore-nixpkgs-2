From: "telotortium" <telotortium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/anki-sync-server: init
Date: Tue, 28 Nov 2023 02:16:41 +0000
Message-ID: <257692.rc1406991277@nixpkgs.nixlore.dev>
In-Reply-To: <257692.rc1403218407@nixpkgs.nixlore.dev>
References: <257692@nixpkgs.nixlore.dev> <257692.rc1403218407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257692#discussion_r1406991277
X-GitHub-Login: telotortium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -148,6 +148,10 @@
>  
>  - [c2FmZQ](https://github.com/c2FmZQ/c2FmZQ/), an application that can securely encrypt, store, and share files, including but not limited to pictures and videos. Available as [services.c2fmzq-server](#opt-services.c2fmzq-server.enable).
>  
> +- [Anki Sync Server](https://docs.ankiweb.net/sync-server.html). Added the anki-sync-server service to use the Anki Sync Server built into recent versions of Anki. Enable with [services.anki-sync-server.enable](#opt-services.anki-sync-server.enable).
> +
> +  This replaces the [`ankisyncd` NixOS module](#opt-services.ankisyncd.enable), but `ankisyncd` is still useful for older Anki clients.

Maybe we can update ankisyncd in a separate smaller PR - I want to get this one in.
