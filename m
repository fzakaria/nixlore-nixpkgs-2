From: "gavinrogers" <gavinrogers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] writePSQLFile: init
Date: Tue, 13 Sep 2022 17:48:12 +0000
Message-ID: <191090.c1245749842@nixpkgs.nixlore.dev>
In-Reply-To: <191090@nixpkgs.nixlore.dev>
References: <191090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191090#issuecomment-1245749842
X-GitHub-Login: gavinrogers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems like an elegant refinement.notich is needed in the way of testing, but if i understand right, ot could break a lot of legacy sqp (this is a meta situation).

Could someone at the nix.camp fire up tree and sbuild a pile of (if not all amd any which contain sql , either in the derivation or in the installer (tribler used to do this)) derivations with this check added

@zimbatm this seems like up your alley, could we trouble you for a thumbs up or amy other feedback? I cam give you a lush ride to/from the camp for your helpful critixism)
