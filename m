From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mastodon: 3.5.3 -> 4.0.2
Date: Wed, 16 Nov 2022 11:37:08 +0000
Message-ID: <199869.rc1023883141@nixpkgs.nixlore.dev>
In-Reply-To: <199869.rc1023862393@nixpkgs.nixlore.dev>
References: <199869@nixpkgs.nixlore.dev> <199869.rc1023862393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199869#discussion_r1023883141
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -379,6 +379,8 @@ Available as [services.patroni](options.html#opt-services.patroni.enable).
>  
>  - There is a new module for the `xfconf` program (the Xfce configuration storage system), which has a dbus service.
>  
> +- The Mastodon package got upgraded from the major version 3 to 4. See the [v4.0.0 release notes](https://github.com/mastodon/mastodon/releases/tag/v4.0.0) on migration recommendations.
> +

If `services.mastodon.automaticMigrations = true`, then migration is performed automatically.
