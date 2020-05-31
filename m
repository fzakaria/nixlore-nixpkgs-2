From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.bitcoinlib: 0.9.0 -> 0.11.0
Date: Sun, 31 May 2020 13:18:29 +0000
Message-ID: <89247.c636470413@nixpkgs.nixlore.dev>
In-Reply-To: <89247@nixpkgs.nixlore.dev>
References: <89247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89247#issuecomment-636470413
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relaxed the dependency constraint in opentimestamps, now it builds and even seems to work (opentimestamps/python-opentimestamps#43):

Result of `nixpkgs-review pr 89247` [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built:
- opentimestamps-client

- python37Packages.bitcoinlib

- python37Packages.opentimestamps

- python38Packages.bitcoinlib

- python38Packages.opentimestamps

- zeronet
