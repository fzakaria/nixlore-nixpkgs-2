From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] *: sha256 = sha256-.. => hash = sha256-..
Date: Mon, 08 Feb 2021 18:45:17 +0000
Message-ID: <112388.c775360350@nixpkgs.nixlore.dev>
In-Reply-To: <112388@nixpkgs.nixlore.dev>
References: <112388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112388#issuecomment-775360350
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Anyone can do `nix to-sri --type sha256 0f7xysk0cl48q7i28m25hasmrp30grgm3kah0s7xmkjgm33887pi` @SuperSandro2000

Yea, but it's not a good user experience. At the very least I don't think we should be requesting changes to PR because they have a `sha256 = <base32 hash>;`.

Once 2.4 is stable, then the changes will mostly be `sha256` -> `hash`, as the sri hash will be default.
