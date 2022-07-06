From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.xmlm: 1.3.0 -> 1.4.0
Date: Wed, 06 Jul 2022 04:05:31 +0000
Message-ID: <180150.c1175757217@nixpkgs.nixlore.dev>
In-Reply-To: <180150@nixpkgs.nixlore.dev>
References: <180150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180150#issuecomment-1175757217
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My bad. This derivation does not use `buildDunePackage` so the `minimalOCamlVersion` attribute is ignored. You should leave the test that is already there and raise the lower bound.
