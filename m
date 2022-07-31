From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: cabal2json
Date: Sun, 31 Jul 2022 17:19:36 +0000
Message-ID: <181242.c1200465388@nixpkgs.nixlore.dev>
In-Reply-To: <181242@nixpkgs.nixlore.dev>
References: <181242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181242#issuecomment-1200465388
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Instead, we should use `markUnbroken` in the `configiguration-8.10.x.nix`.

Will  `markUnbroken` be enough to make the package build with hydra, or do I have to do something with the `hydraPlatforms` as well?
