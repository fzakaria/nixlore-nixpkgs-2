From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/python: use callPackage from the python scope
Date: Tue, 21 Mar 2023 19:58:13 +0000
Message-ID: <222413.c1478501519@nixpkgs.nixlore.dev>
In-Reply-To: <222413@nixpkgs.nixlore.dev>
References: <222413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222413#issuecomment-1478501519
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know what the intention is here, but I absolutely want us to avoid calling from one scope in another scope, so *no* `python38Packages.callPackage` in `all-packages.nix` for example.
