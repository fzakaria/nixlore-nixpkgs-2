From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.xmlm: 1.3.0 -> 1.4.0
Date: Wed, 06 Jul 2022 12:14:45 +0000
Message-ID: <180150.c1176148525@nixpkgs.nixlore.dev>
In-Reply-To: <180150@nixpkgs.nixlore.dev>
References: <180150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180150#issuecomment-1176148525
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My bad. This derivation does not use `buildDunePackage` so the `minimalOCamlVersion` attribute is ignored. You should leave the test that is already there and raise the lower bound.

Done. The sad part is not noticing it on my own.
