From: "ppenguin" <ppenguin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request - Kopia
Date: Fri, 29 Sep 2023 19:25:57 +0000
Message-ID: <163024.c1741381463@nixpkgs.nixlore.dev>
In-Reply-To: <163024@nixpkgs.nixlore.dev>
References: <163024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163024#issuecomment-1741381463
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tecosaur did you have any progress on the module? I'm considering the same, so we might cooperate on it. Shouldn't be too hard to do it incrementally, start with basic functionality and extend later.

> Randomly stumbled upon this implementation - https://github.com/xddxdd/nixos-config/blob/8eeba4e85b70a6ccf0830d8fb743c34a12d6239e/nixos/server-components/backup.nix which might be useful if someone wants to tackle this.

This could sure give some inspiration, though I'd probably structure the settings a bit differently to make it more suitable for a nixos module and to have clearer mappings of the `repo`, `snapshot` and `sources` abstractions.
