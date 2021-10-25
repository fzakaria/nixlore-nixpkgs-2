From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Mon, 25 Oct 2021 10:51:47 +0000
Message-ID: <119110.c950792861@nixpkgs.nixlore.dev>
In-Reply-To: <119110@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#issuecomment-950792861
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package won't build, apparently.  ([on](https://hydra.nixos.org/build/156609774) Hydra and locally)

> I just built successfully peertube on darwin 2 hours ago, did anything change ?

Note that as-merged the package specifies only x86_64-linux in `meta.platforms`, so Hydra and nix generally won't attempt to build on others.
