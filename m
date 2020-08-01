From: "greizgh" <greizgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keycloak: init module
Date: Sat, 01 Aug 2020 16:57:09 +0000
Message-ID: <91734.c667559366@nixpkgs.nixlore.dev>
In-Reply-To: <91734@nixpkgs.nixlore.dev>
References: <91734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91734#issuecomment-667559366
X-GitHub-Login: greizgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that the current package does not provide database support, the jdbc driver needs to be provided "in-tree" to keycloack: [relevant documentation](https://www.keycloak.org/docs/latest/server_installation/#package-the-jdbc-driver).
But maybe this should be handled by the derivation through a `withPostgresql` flag?
