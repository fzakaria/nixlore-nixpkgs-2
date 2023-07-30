From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk2,gtk3: rename derivation name
Date: Sun, 30 Jul 2023 22:21:47 +0000
Message-ID: <246248.r1553714481@nixpkgs.nixlore.dev>
In-Reply-To: <246248@nixpkgs.nixlore.dev>
References: <246248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246248#pullrequestreview-1553714481
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Including major version is redundant with the `version` attribute as well as just plain ugly. But I guess it is needed until Nix stops considering all derivations with the same `pname` portion of the `name` to be the same package.

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
