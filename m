From: "afontaine" <afontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmk: 0.0.45 -> 0.0.52
Date: Wed, 23 Jun 2021 14:03:29 +0000
Message-ID: <127863.c866864421@nixpkgs.nixlore.dev>
In-Reply-To: <127863@nixpkgs.nixlore.dev>
References: <127863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127863#issuecomment-866864421
X-GitHub-Login: afontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like `pyusb` [patches itself](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/pyusb/default.nix#L17), as does [`hidapi`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/hidapi/default.nix#L28)
