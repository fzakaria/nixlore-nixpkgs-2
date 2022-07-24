From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freshBootstrapTools: rename from stdenvBootstrapTools
Date: Sun, 24 Jul 2022 08:39:45 +0000
Message-ID: <182058.c1193273389@nixpkgs.nixlore.dev>
In-Reply-To: <182058@nixpkgs.nixlore.dev>
References: <182058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182058#issuecomment-1193273389
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @trofi, I think you edited my comment instead of replying to it...

Gah! My apologies! I hope I did not butcher it while restoring it. No idea why I cleackied `edit` instead of Reply. Trying again as a reply:

> Yes, but where is the list of repository/branch/expressions that are run automatically? In other words, from your link: Where did pkgs/top-level/release.nix come from?
> > Nix expression: 	pkgs/top-level/release.nix in input nixpkgs

I think people typed it in using web UI. I would guess administrator privileges give you that. json API exposes it as well: https://github.com/NixOS/hydra/blob/master/hydra-api.yaml#L148
