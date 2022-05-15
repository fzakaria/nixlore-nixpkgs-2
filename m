From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: add git-jump to PATH
Date: Sun, 15 May 2022 21:24:45 +0000
Message-ID: <172091.c1127039556@nixpkgs.nixlore.dev>
In-Reply-To: <172091@nixpkgs.nixlore.dev>
References: <172091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172091#issuecomment-1127039556
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMO it's wrong. I'd prefer if we'd stop doing that.

Whats wrong about this? If we have the files hidden deeply in ``share`` we can also add a symlink to bin. Not like its going to break something.

> Those tools aren't part of a normal installation and it isn't that inconvenient to add them to `$PATH`, if necessary.

The completion script is also not part of the standard installation and installed by many distributions from contrib.

---

Can we please move this discussion to another place? It is unlikely that we are going to remove everything from contrib in this PR.
