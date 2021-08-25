From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keycloak service is broken in recent nixpkgs
Date: Wed, 25 Aug 2021 13:48:52 +0000
Message-ID: <135313.c905517831@nixpkgs.nixlore.dev>
In-Reply-To: <135313@nixpkgs.nixlore.dev>
References: <135313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135313#issuecomment-905517831
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternatively in this specific case you could also manually set `services.postgresql.package = pkgs.postgresql_11` e.g. if you would like to set your `stateVersion` to `21.11` for some reason. As far as I understand this is strongly discouraged for production nixos-unstable systems as it immediately applies breaking changes that are commited to the main branch.
