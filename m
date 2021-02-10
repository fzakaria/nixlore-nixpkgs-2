From: "wiltaylor" <wiltaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PCIUtils out of date pci.ids
Date: Wed, 10 Feb 2021 12:00:15 +0000
Message-ID: <112644.c776659385@nixpkgs.nixlore.dev>
In-Reply-To: <112644@nixpkgs.nixlore.dev>
References: <112644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112644#issuecomment-776659385
X-GitHub-Login: wiltaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should also mention when running strace on lspci it reads the pci.ids file from /nix/store/464020m9r6mhsivgp9v1bhkyzz5pa0gq-pciutils-3.7.0/share/pci.ids and not from hwdata like I originally thought.
