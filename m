From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/duplicati: Add dataDir to service
Date: Sat, 25 Dec 2021 00:38:13 +0000
Message-ID: <152043.rc775092825@nixpkgs.nixlore.dev>
In-Reply-To: <152043.patch.c7008f8fdf49@nixpkgs.nixlore.dev>
References: <152043@nixpkgs.nixlore.dev> <152043.patch.c7008f8fdf49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152043#discussion_r775092825
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
> @@ -78,3 +78,5 @@ In addition to numerous new and upgraded packages, this release has the followin
>    added, decoupling the setting of `SSH_ASKPASS` from
>    `services.xserver.enable`. This allows easy usage in non-X11 environments,
>    e.g. Wayland.
> +
> +- The option `services.duplicati.dataDir` option has been added to allow changing the location of duplicati's files.

```suggestion
- The option `services.duplicati.dataDir` has been added to allow changing the location of duplicati's files.
```
