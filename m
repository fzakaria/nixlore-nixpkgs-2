From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.yaml: 3.0.0 -> 3.1.0
Date: Tue, 05 Jul 2022 13:14:57 +0000
Message-ID: <180139.c1175047070@nixpkgs.nixlore.dev>
In-Reply-To: <180139@nixpkgs.nixlore.dev>
References: <180139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180139#issuecomment-1175047070
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl I've noticed that you add `minimalOCamlVersion` before `src` (which is fetch/unpack phase). And `minimalOCamlVersion` seems to be related to configure phase. So I happen to add `minimalOCamlVersion` after `src` because of this. The same applies to `duneVersion`. Can we agree to follow the usual nix phases? It seemed more logical (to me at least).
