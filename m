From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Heroic Game Launcher repackaging
Date: Tue, 23 Aug 2022 09:36:22 +0000
Message-ID: <187960.rc952385736@nixpkgs.nixlore.dev>
In-Reply-To: <187960.rc952366525@nixpkgs.nixlore.dev>
References: <187960@nixpkgs.nixlore.dev> <187960.rc952366525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187960#discussion_r952385736
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -164,6 +164,8 @@ Use `configure.packages` instead.
>  
>  - The `pass-secret-service` package now includes systemd units from upstream, so adding it to the NixOS `services.dbus.packages` option will make it start automatically as a systemd user service when an application tries to talk to the libsecret D-Bus API.
>  
> +- The `heroic` package is now wrapped in a FHS environment so that [third-party Wine builds](https://github.com/Heroic-Games-Launcher/HeroicGamesLauncher/wiki/How-To:-Wine-and-Proton) (such as Wine-GE) will work.  The bare `heroic` package is named `heroic-unwrapped`.
> +

I was unsure, so I thought it better to add one.  I shall drop it.
