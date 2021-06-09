From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tensorflow: 2.4.1 -> 2.5.0
Date: Wed, 09 Jun 2021 02:44:56 +0000
Message-ID: <125328.c857328292@nixpkgs.nixlore.dev>
In-Reply-To: <125328@nixpkgs.nixlore.dev>
References: <125328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125328#issuecomment-857328292
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we want TF to be able to load keras weights with the new hdf5, we need TF 2.5.

We could have this working and backport it to 21.05 to resolve this issue: https://github.com/NixOS/nixpkgs/issues/124599
