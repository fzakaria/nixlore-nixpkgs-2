From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: update user and group descriptions
Date: Wed, 01 Dec 2021 19:33:15 +0000
Message-ID: <148043.rc760509947@nixpkgs.nixlore.dev>
In-Reply-To: <148043.rc760017786@nixpkgs.nixlore.dev>
References: <148043@nixpkgs.nixlore.dev> <148043.rc760017786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148043#discussion_r760509947
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mpd.nix b/nixos/modules/services/audio/mpd.nix
> @@ -120,13 +120,29 @@ in {
> [...]
>          default = name;
> -        description = "User account under which MPD runs.";
> +        description = ''
> +          User account under which MPD runs.
> +
> +          <note><para>
> +          If left as the default value this user will automatically be created
> +          on system activation, otherwise the sysadmin is responsible for

Probably because Windows on enduser machines always asked to consult the administrator. Sobering experience.
