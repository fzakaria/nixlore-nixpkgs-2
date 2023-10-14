From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.tensorflow-bin: 2.13.0 -> 2.15.0
Date: Sat, 14 Oct 2023 21:32:51 +0000
Message-ID: <258546.c1763186506@nixpkgs.nixlore.dev>
In-Reply-To: <258546@nixpkgs.nixlore.dev>
References: <258546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258546#issuecomment-1763186506
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`tensorflow` builds fine for me on x86, with and without CUDA.
If all the versions/flavors build fine, **I would plead to merge this ASAP.**
Indeed, several packages are broken as they depend on TF. Furthermore, this could let us update many packages in the python ecosystem.

EDIT: This comment was supposed to be posted on #255998
