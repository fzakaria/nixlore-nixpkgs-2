From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/anki-sync-server: init
Date: Tue, 28 Nov 2023 10:54:17 +0000
Message-ID: <257692.rc1407577254@nixpkgs.nixlore.dev>
In-Reply-To: <257692.patch.8fe9c18ed398@nixpkgs.nixlore.dev>
References: <257692@nixpkgs.nixlore.dev> <257692.patch.8fe9c18ed398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257692#discussion_r1407577254
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -14,7 +14,9 @@ In addition to numerous new and upgraded packages, this release has the followin
> 
> -- Create the first release note entry in this section!
> +- [Anki Sync Server](https://docs.ankiweb.net/sync-server.html). Added the anki-sync-server service to use the Anki Sync Server built into recent versions of Anki. Enable with [services.anki-sync-server.enable](#opt-services.anki-sync-server.enable).
> +
> +  This replaces the [`ankisyncd` NixOS module](#opt-services.ankisyncd.enable), but `ankisyncd` is still useful for older Anki clients.

(continuing other outdated thread here)
happy to make the modification in the ankisyncd module later but this is just wrong as clients supported are the same, let's just write will be deprecated or something.
