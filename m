From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bump wmii_hg and libixp_hg
Date: Mon, 25 Apr 2022 22:44:16 +0000
Message-ID: <170259.r952522065@nixpkgs.nixlore.dev>
In-Reply-To: <170259@nixpkgs.nixlore.dev>
References: <170259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170259#pullrequestreview-952522065
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why to the packages end in `-hg`?

Please replace patchPhase with postPatch and configurePhase with postConfigure.
