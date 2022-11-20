From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Various buildNpmPackage fixes
Date: Sun, 20 Nov 2022 01:02:20 +0000
Message-ID: <200470.c1321004268@nixpkgs.nixlore.dev>
In-Reply-To: <200470@nixpkgs.nixlore.dev>
References: <200470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200470#issuecomment-1321004268
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @reckenrode @delroth @mweinelt @lilyinstarlight Please test your packages with these new commits, note that this requires a hash change (see the descriptions of [e543e08](https://github.com/NixOS/nixpkgs/commit/e543e08fd589a49c841eb9f74aa1354eae114984) and [718616f](https://github.com/NixOS/nixpkgs/commit/718616f78ca67c243af0dec0c35ee13b830546d5) if you want to know why).

Regenerated the `npmDepsHash` and `nix build` the derivation successfully.
