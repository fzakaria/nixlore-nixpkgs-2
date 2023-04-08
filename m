From: "cmm" <cmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zerotierone: 1.10.3 -> 1.10.6
Date: Sat, 08 Apr 2023 18:49:35 +0000
Message-ID: <224992.c1500954418@nixpkgs.nixlore.dev>
In-Reply-To: <224992@nixpkgs.nixlore.dev>
References: <224992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224992#issuecomment-1500954418
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changed to `builtins.fetchurl` the lock file instead of duplicating it in the derivation source, at least `nixpkgs-review` seems to be happy with that (EDIT nope)
