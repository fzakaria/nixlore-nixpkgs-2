From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytest-check-hook.sh: delete pytest bytecode after install
Date: Sun, 03 Oct 2021 21:07:12 +0000
Message-ID: <140179.r769672451@nixpkgs.nixlore.dev>
In-Reply-To: <140179@nixpkgs.nixlore.dev>
References: <140179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140179#pullrequestreview-769672451
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The code looks good to me, but you may want to defer to someone with more nix experience than myself.  I tested this with `python39Packages.pandas` on NixOS x86_64, the pytest bytecode previously present in the build output has been removed, and everything else is still working.

Reviewed-by: newAM <newAM@users.noreply.github.com>
