From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv/setup.sh: fix consumeEntire in bash5
Date: Wed, 04 Aug 2021 08:33:41 +0000
Message-ID: <108101.c892473337@nixpkgs.nixlore.dev>
In-Reply-To: <108101@nixpkgs.nixlore.dev>
References: <108101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108101#issuecomment-892473337
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andersk Thank you for your answer. It makes sense

Just a small update on this. The bash_5 update is stuck with an error that doesn't make sense to me (one of the nix tests failing). I'm going to try to get some more information on it.
If I fail to do that in a timely manner, I will batch this fix with other proposed shell improvements and submit it to the hydra team for testing, in the hope of getting this merged before the bash_5 upgrade.
