From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.httpx: 0.19.0 -> 0.21.1
Date: Sat, 13 Nov 2021 13:39:16 +0000
Message-ID: <141974.c968070359@nixpkgs.nixlore.dev>
In-Reply-To: <141974@nixpkgs.nixlore.dev>
References: <141974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141974#issuecomment-968070359
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- home-assistant: one failure caused by `nam` integration
- python38Packages.datasette-template-sql: will be access with `sqlite-utils` which is in `staging`
- https://hydra.nixos.org/build/158060401 should be fixed with the added patch for `httpx-socks`

ZHF: #144627
