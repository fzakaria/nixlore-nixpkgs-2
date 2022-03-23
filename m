From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cryptography-vectors: normalise attr name
Date: Wed, 23 Mar 2022 19:26:35 +0000
Message-ID: <165380.r919330163@nixpkgs.nixlore.dev>
In-Reply-To: <165380@nixpkgs.nixlore.dev>
References: <165380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165380#pullrequestreview-919330163
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

While at it we could also consider dropping this package from pkgs/top-level/python-packages.nix. IMO it doesn't really belong there and it should be enough to expose it via (e.g.) `passthru.vectors`.

This package only contains test vectors for the Cryptography package (to avoid bloating the real package).
