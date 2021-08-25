From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keycloak service is broken in recent nixpkgs
Date: Wed, 25 Aug 2021 13:47:32 +0000
Message-ID: <135313.c905516839@nixpkgs.nixlore.dev>
In-Reply-To: <135313@nixpkgs.nixlore.dev>
References: <135313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135313#issuecomment-905516839
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dhess
If you want to use nixos-unstable somewhat stabley as far as I understand it you should set `stateVersion` to the latest released version (`21.05` currently). This is general advice.

This should revert PostgreSQL back to version 11 (https://github.com/NixOS/nixpkgs/blob/6248814b6892af7dc0cf973b49690fd102088e02/nixos/modules/services/databases/postgresql.nix#L292-L299) which **should** have you existing data.
