From: "Sohalt" <Sohalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photoprism: init at 2020-09-21
Date: Thu, 12 Nov 2020 19:37:14 +0000
Message-ID: <99016.c726296944@nixpkgs.nixlore.dev>
In-Reply-To: <99016@nixpkgs.nixlore.dev>
References: <99016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99016#issuecomment-726296944
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andir I've tried to adapt your derivation to use npmlock2nix, but failed (When I try to set `packageLockJson` to `src + "/frontend/package-lock.json"` I get `/nix/store/ib6rys6q6pybfll90pdm4z3gzh2bhm95-source/frontend/package-lock.json must a path`). Do you think you can find the time to upstream your version? Not sure, if I can be of any help, but if you think so, just ping me.
