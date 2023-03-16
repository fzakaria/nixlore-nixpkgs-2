From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitea: new options and settings refactor
Date: Thu, 16 Mar 2023 00:09:02 +0000
Message-ID: <206179.rc1137906091@nixpkgs.nixlore.dev>
In-Reply-To: <206179.rc1134666759@nixpkgs.nixlore.dev>
References: <206179@nixpkgs.nixlore.dev> <206179.rc1134666759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206179#discussion_r1137906091
X-GitHub-Login: ThinkChaos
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

Thanks, will do next time.
