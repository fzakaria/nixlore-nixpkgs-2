From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] test-driver.py: randomize VM tmp state dir name
Date: Wed, 17 Jun 2020 11:35:46 +0000
Message-ID: <90663.c645320623@nixpkgs.nixlore.dev>
In-Reply-To: <90663@nixpkgs.nixlore.dev>
References: <90663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90663#issuecomment-645320623
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I for one would appreciate a `--impure` (or similar named) flag to enable that feature. In most cases I don't want shared state but sometimes I need it. It should be opt-in. Most impure things are (moving towards) opt-in in the Nix world.
