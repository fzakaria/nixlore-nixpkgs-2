From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fslint: init at 2.46
Date: Mon, 10 Aug 2020 13:42:13 +0000
Message-ID: <92833.c671361524@nixpkgs.nixlore.dev>
In-Reply-To: <92833@nixpkgs.nixlore.dev>
References: <92833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92833#issuecomment-671361524
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

made small adjustments to the `installPhase` and changed `patchPhase` into `prePatch`.
The software still runs as expected.

Ran `nix path-info -Sh $(which fslint)` which results in
`/nix/store/24j64ddbq21gs8ziayw7h44a0ssj93xp-fslint-2.46	 844.8M`
