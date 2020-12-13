From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDunePackage: use dune install instead of opaline
Date: Sun, 13 Dec 2020 09:32:08 +0000
Message-ID: <106150.c743979079@nixpkgs.nixlore.dev>
In-Reply-To: <106150@nixpkgs.nixlore.dev>
References: <106150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106150#issuecomment-743979079
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The JSoO stuff should go away once #106343 is merged.

Also, I don’t think that merging into staging first makes much sense, as hydra does not build so many OCaml packages.
