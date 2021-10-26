From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hasura: 2.0.7 -> 2.0.9
Date: Tue, 26 Oct 2021 05:10:22 +0000
Message-ID: <139621.c951566475@nixpkgs.nixlore.dev>
In-Reply-To: <139621@nixpkgs.nixlore.dev>
References: <139621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139621#issuecomment-951566475
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Lassulus FYI. I have now built both console-assets and hasura-cli-ext with nix for myself. If you get far enough to try out Hasura for real before I have polished my work into a pull, just ping me. Building also hasura-cli-ext and wrapping hasura-cli to use it is necessary to support Hasura metadata migrations. And we do want to include console-assets to remove one CDN dependency from the UI.
