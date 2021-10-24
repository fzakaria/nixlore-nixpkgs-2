From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hasura: 2.0.7 -> 2.0.9
Date: Sun, 24 Oct 2021 07:51:04 +0000
Message-ID: <139621.c950278197@nixpkgs.nixlore.dev>
In-Reply-To: <139621@nixpkgs.nixlore.dev>
References: <139621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139621#issuecomment-950278197
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Lassulus How have you been using hasura-graphql-engine and hasura-cli from nixpkgs by yourself? Have you been using the web console or managing state with hasura-cli? I'm just wondering, if I am still missing something.

By default, hasura web console uses UI assets from CDN and that fails, because there is no assets for version `-`. But sure that enforces me to always serve local assets, which is a good thing.

hasura-cli, on the other hand, used to use its version to fetch matching plugins, but that was in 1.3.1 and I'm now only learning how 2.x  works...

Anyway, I try to get these versions to work at first. Thanks for managing to package 2.x for nix!
