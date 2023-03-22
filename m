From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/python: use callPackage from the python scope
Date: Wed, 22 Mar 2023 16:43:51 +0000
Message-ID: <222413.c1479914226@nixpkgs.nixlore.dev>
In-Reply-To: <222413@nixpkgs.nixlore.dev>
References: <222413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222413#issuecomment-1479914226
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know what the intention is here, but I absolutely want us to avoid calling from one scope in another scope, so _no_ `python38Packages.callPackage` in `all-packages.nix` for example.

To fix https://github.com/NixOS/nixpkgs/issues/72167
