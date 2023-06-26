From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] transfer-sh: init at 1.6.0
Date: Mon, 26 Jun 2023 21:57:12 +0000
Message-ID: <239916.c1608372516@nixpkgs.nixlore.dev>
In-Reply-To: <239916@nixpkgs.nixlore.dev>
References: <239916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239916#issuecomment-1608372516
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should module and pkg be separate commits or can I "init at xxx" both at once?

1. One commit for the Nixpkgs package itself
2. One commit for the NixOS module with title `nixos/<moduleName>: init` (when applicable)
3. One commit for the NixOS tests `nixos/tests/<moduleName>: init` (when applicable)
