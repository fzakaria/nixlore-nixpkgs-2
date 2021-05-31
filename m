From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release.nix: add aarch64-darwin as a supportedSystem
Date: Mon, 31 May 2021 09:34:46 +0000
Message-ID: <124887.c851360575@nixpkgs.nixlore.dev>
In-Reply-To: <124887@nixpkgs.nixlore.dev>
References: <124887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124887#issuecomment-851360575
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that this has nothing to do with NixOS, it's a separate darwin job.

Yet this will likely end up with backports to stable almost immediately after they hit unstable as there are likely still a lot of breaking changes required to make aarch64-darwin usable for every day consumption. Not sure how good of an idea that is to enable it retroactively especially since the discussion in the previous aarch64-darwin support PR did never conclude.
