From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/51] haskellPackages: update stackage and hackage
Date: Mon, 12 Jul 2021 07:09:14 +0000
Message-ID: <129606.c878029373@nixpkgs.nixlore.dev>
In-Reply-To: <129606@nixpkgs.nixlore.dev>
References: <129606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129606#issuecomment-878029373
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like #129289 is causing evaluation errors on Hydra: https://hydra.nixos.org/eval/1685596#tabs-errors

Yeah, knew about that one, it's mostly harmless. We could get rid of it by replacing 8.6.5 with 8.10.2 everywhere in bootstrapping, since I don't think there is a musl bindist for 8.6.5.
