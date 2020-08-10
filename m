From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove obsolete attribute goPackagePath in buildGoModule derivations
Date: Mon, 10 Aug 2020 17:04:19 +0000
Message-ID: <95092.c671474758@nixpkgs.nixlore.dev>
In-Reply-To: <95092@nixpkgs.nixlore.dev>
References: <95092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95092#issuecomment-671474758
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildGoModule also has to be changed to remove or make that attribute optional. Currently all the packages are failing to build, see https://github.com/NixOS/nixpkgs/blob/e828343d7c2244e3366dfc1f7eab578ce791ec0d/pkgs/development/go-packages/generic/default.nix#L94-L98
