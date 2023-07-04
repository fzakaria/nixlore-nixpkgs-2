From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubo: 0.20.0 -> 0.21.0
Date: Tue, 04 Jul 2023 14:44:58 +0000
Message-ID: <241481.c1620386929@nixpkgs.nixlore.dev>
In-Reply-To: <241481@nixpkgs.nixlore.dev>
References: <241481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241481#issuecomment-1620386929
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The AcceleratedDHT experimental configuration flag graduated to stable, kubo should auto migrate the configuration, but I'm unsure if we should also warn the user via the module?

Yes, because the migration is run only once while the NixOS module replaces the config file every time. The user configuration is also applied after the migration.
