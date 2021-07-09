From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/51] haskellPackages: update stackage and hackage
Date: Fri, 09 Jul 2021 14:30:32 +0000
Message-ID: <129606.c877231448@nixpkgs.nixlore.dev>
In-Reply-To: <129606@nixpkgs.nixlore.dev>
References: <129606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129606#issuecomment-877231448
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @sternenseemann: `rel8` is failing because the (only) version of opaleye we have is too new. Should we add an older opaleye to non-hackage-packages or look at patches for rel8?

Yeah, I've looked into it, but the upstream patch doesn't apply cleanly on the last release. I'm unsure, but I think downgrading opaleye globally may be fine (or bugging upstream for a new release).
