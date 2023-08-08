From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.05] kicad: 7.0.2 -> 7.0.6
Date: Tue, 08 Aug 2023 17:21:37 +0000
Message-ID: <247816.c1670016033@nixpkgs.nixlore.dev>
In-Reply-To: <247816@nixpkgs.nixlore.dev>
References: <247816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247816#issuecomment-1670016033
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (you could have just cherry-picked updates and squashed them, or ran `update.sh stable`)

Right, indeed I manually copypasted the diff to master because I didn't feel like cherry picking multiple commits.

Was unaware the `update.sh` script also supports updating stable only. Updated the PR to use `update.sh` output instead.
