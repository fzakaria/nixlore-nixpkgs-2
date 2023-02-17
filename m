From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: use sudo when whoami != root
Date: Fri, 17 Feb 2023 13:42:11 +0000
Message-ID: <216710.rc1109827474@nixpkgs.nixlore.dev>
In-Reply-To: <216710.patch.ff8fd21304e9@nixpkgs.nixlore.dev>
References: <216710@nixpkgs.nixlore.dev> <216710.patch.ff8fd21304e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216710#discussion_r1109827474
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -262,3 +262,5 @@ In addition to numerous new and upgraded packages, this release has the followin
>  - The option `services.nomad.extraSettingsPlugins` has been fixed to allow more than one plugin in the path.
>  
>  - The option `services.prometheus.exporters.pihole.interval` does not exist anymore and has been removed.
> +
> +- `nixos-rebuild` now uses `sudo` when deploying to localhost as a non-root user. This behaviour can be disabled with `--no-auto-sudo`.

Please see the comment ``
``
