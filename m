From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] config.allowAliases: add NIXPKGS_ALLOW_ALIASES to have an easy way to
Date: Thu, 17 Nov 2022 23:03:05 +0000
Message-ID: <201619.c1319321802@nixpkgs.nixlore.dev>
In-Reply-To: <201619@nixpkgs.nixlore.dev>
References: <201619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201619#issuecomment-1319321802
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> as such there is little incentive to disable aliases (why would you ?).

If you contribute regularly you want to have them disabled to not get reminded about them from ofborg.

Also ofborg does not check for them in unfree packages which can lead to surprising breakes.

---

An easy way to turn them of is to add ``{ allowAliases = false; }`` to ``~/.config/nixpkgs/config.nix`` and run with ``--impure``.
