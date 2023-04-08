From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkYarnPackage: fix uncopied resolutions field
Date: Sat, 08 Apr 2023 00:12:05 +0000
Message-ID: <214952.r1376673460@nixpkgs.nixlore.dev>
In-Reply-To: <214952@nixpkgs.nixlore.dev>
References: <214952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214952#pullrequestreview-1376673460
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me! No regressions against master either

---

Result of `nixpkgs-review pr 214952` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- micropad

  6 packages failed to build: (all broken in master)

- apache-airflow (python310Packages.apache-airflow) (dependency marked broken on master)
- apache-airflow.dist (python310Packages.apache-airflow.dist) (dependency marked broken on master)
- plausible (broken on master - Hydra failure <https://hydra.nixos.org/build/214562347>)
- python311Packages.apache-airflow (dependency marked broken on master)
- python311Packages.apache-airflow.dist (dependency marked broken on master)
- zammad (broken on master - Hydra failure <https://hydra.nixos.org/build/214559699>)

  31 packages built:

- gotify-server
- grafana-image-renderer
- hedgedoc
- heroic
- heroic-unwrapped
- jellyseerr
- lemmy-ui
- listmonk
- matrix-alertmanager
- matrix-appservice-discord
- matrix-appservice-slack
- matrix-hookshot
- meshcentral
- mirakurun
- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist
- pomerium
- powerdns-admin
- puppeteer-cli
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- sharedown
- synapse-admin
- uivonim
- v2raya
- woodpecker-server
- yarn2nix

Reviewed-by: lilyinstarlight <lilyinstarlight@users.noreply.github.com>
