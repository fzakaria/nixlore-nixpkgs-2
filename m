From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add btcpayserver
Date: Thu, 03 Sep 2020 18:19:50 +0000
Message-ID: <95104.r482091348@nixpkgs.nixlore.dev>
In-Reply-To: <95104@nixpkgs.nixlore.dev>
References: <95104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95104#pullrequestreview-482091348
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please add the following changes: https://github.com/erikarvstedt/nixpkgs/commits/add-btcpayserver
See the individual commit messages for details. Highlights:
- the script can now update the pkgs to the lastest release
- ~10x faster pkg build time
- decreased pkg output size : 830M -> 6.6M (nbxplorer), 1.5G -> 77M (btcpayserver)
- much faster `deps.nix` generation

Here's the squashed branch including these changes: https://github.com/erikarvstedt/nixpkgs/commits/add-btcpayserver-squashed
Note the updated version in the nbxplorer commit message.
