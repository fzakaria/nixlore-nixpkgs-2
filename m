From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libngspice: 34 -> 36
Date: Sun, 27 Feb 2022 14:15:31 +0000
Message-ID: <162038.r894508545@nixpkgs.nixlore.dev>
In-Reply-To: <162038@nixpkgs.nixlore.dev>
References: <162038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162038#pullrequestreview-894508545
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 162038` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- kicad-small
- kicad-unstable-small
- python310Packages.kicad
- python39Packages.kicad

  5 packages built:

- libngspice
- python310Packages.pyspice
- python310Packages.skidl
- python39Packages.pyspice
- python39Packages.skidl

kicad is already failing on Hydra ;
see #135607
