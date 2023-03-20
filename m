From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitea: new options and settings refactor
Date: Mon, 20 Mar 2023 20:12:04 +0000
Message-ID: <206179.rc1142628798@nixpkgs.nixlore.dev>
In-Reply-To: <206179.patch.70cf02924e65@nixpkgs.nixlore.dev>
References: <206179@nixpkgs.nixlore.dev> <206179.patch.70cf02924e65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206179#discussion_r1142628798
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -288,3 +288,5 @@ In addition to numerous new and upgraded packages, this release has the followin
>  - The option `services.prometheus.exporters.pihole.interval` does not exist anymore and has been removed.
>  
>  - `k3s` can now be configured with an EnvironmentFile for its systemd service, allowing secrets to be provided without ending up in the Nix Store.
> +
> +- `gitea` module options have been made more RFC042 conforming (i.e. more options are now in `settings`)

I wouldn't expect an average NixOS admin who's not involved with upstream development at all to know what RFC42 is about (despite the nice number :p)

Hence I'd prefer to provide a few more details, i.e. that a bunch of options don't exist anymore, but can be set with `services.gitea.settings` and that the keys match the upstream config params now.
