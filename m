From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv.mkDerivation: Reject MD5 in outputHash
Date: Sat, 23 Sep 2023 22:07:55 +0000
Message-ID: <255150.c1732419604@nixpkgs.nixlore.dev>
In-Reply-To: <255150@nixpkgs.nixlore.dev>
References: <255150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255150#issuecomment-1732419604
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice! But considering that md5 is practically not used anywhere, we should make sure this doesn't noticeable affect performance. Currently [these are the stats](https://github.com/NixOS/nixpkgs/pull/255150/checks?check_run_id=16804848788), with a 0.22% increase in memory usage. I think this can be improved, I'll make some suggestions.
