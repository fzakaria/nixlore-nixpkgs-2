From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hedgedoc: unpin nodejs_16
Date: Sat, 20 May 2023 16:08:40 +0000
Message-ID: <232919.c1555943226@nixpkgs.nixlore.dev>
In-Reply-To: <232919@nixpkgs.nixlore.dev>
References: <232919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232919#issuecomment-1555943226
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is only working because we are using the prebuild frontend. [According to one of the devs](https://github.com/NixOS/nixpkgs/pull/198754#issuecomment-1304457069) the frontend cannot be build with nodejs 18 but node2nix was confused with the dev and prod dependencies anyway, so we started to ship the prebuild one. Anyway according to upstream this is unsupported but my limited testing locally also seemed to work. Command to start hedgedoc is ``CMD_DOMAIN=localhost:3000 CMD_DB_DIALECT=sqlite CMD_CSP_ENABLE=false ./result/bin/hedgedoc``
