From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] {caddy2,h2o}: use hash of path as ETag in Nix store (take 2)
Date: Fri, 31 Mar 2023 22:15:03 +0000
Message-ID: <222354.rc1154948711@nixpkgs.nixlore.dev>
In-Reply-To: <222354.patch.2a3ac2fbfb23@nixpkgs.nixlore.dev>
References: <222354@nixpkgs.nixlore.dev> <222354.patch.2a3ac2fbfb23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222354#discussion_r1154948711
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -316,3 +316,5 @@ In addition to numerous new and upgraded packages, this release has the followin
>  - The option `services.prometheus.exporters.pihole.interval` does not exist anymore and has been removed.
>  
>  - `k3s` can now be configured with an EnvironmentFile for its systemd service, allowing secrets to be provided without ending up in the Nix Store.
> +
> +- The ETag sent by the Caddy and H2O web servers is now calculated using the Nix store path.

Please see the comment below the headline
