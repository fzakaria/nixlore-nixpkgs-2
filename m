From: "bennyandresen" <bennyandresen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm-ce-20.2.0 -> 20.3.0 + darwin support.
Date: Mon, 14 Dec 2020 16:20:02 +0000
Message-ID: <105815.c744549444@nixpkgs.nixlore.dev>
In-Reply-To: <105815@nixpkgs.nixlore.dev>
References: <105815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105815#issuecomment-744549444
X-GitHub-Login: bennyandresen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reproduction purposes I never went the "build the package in nixos" because you need to declare every single dependency in Nix.

That would open a whole new can of worms as Hydra won't allow to access the internet to grab dependencies. (Although clojars and maven should be fine for a nixpkgs translation, because they are append-only as far as I know.)
