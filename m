From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sourcetrail: fix hash for SourceTrailPythonIndexer
Date: Thu, 24 Dec 2020 17:52:52 +0000
Message-ID: <107533.c750935533@nixpkgs.nixlore.dev>
In-Reply-To: <107533@nixpkgs.nixlore.dev>
References: <107533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107533#issuecomment-750935533
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built it locally and used the hash it told me it *got* instead of the expected one. I'm not sure if the hash changed upstream or was broken all along (maybe `nix-prefetch-github` without the `--fetch-submodules`?).
