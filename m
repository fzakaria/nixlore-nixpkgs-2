From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dune_2: 2.5.1 -> 2.6.0
Date: Sun, 07 Jun 2020 06:50:09 +0000
Message-ID: <89651.r425792340@nixpkgs.nixlore.dev>
In-Reply-To: <89651@nixpkgs.nixlore.dev>
References: <89651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89651#pullrequestreview-425792340
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This breaks `ocaml-ng.ocamlPackages_4_07.dune-configurator`. Possible fix: set the `minimumOCamlVersion` attribute of that package to 4.08.
