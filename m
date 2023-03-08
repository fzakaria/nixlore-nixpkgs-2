From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rootcint not available
Date: Wed, 08 Mar 2023 18:55:50 +0000
Message-ID: <220160.c1460700635@nixpkgs.nixlore.dev>
In-Reply-To: <220160@nixpkgs.nixlore.dev>
References: <220160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220160#issuecomment-1460700635
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's quite interesting to learn that "bin/rootcint" is available in ROOT 6.

As you say that you are using Nixpkgs 22.11 (i.e. the current stable), what is the exact commit of Nixpkgs you are using? This piece of information happens to get lost in the nix-info output. Could you also provide the ROOT version from Nixpkgs 22.11 with bin/rootcint ?

I remember that there are no big changes made to `pkgs/applications/science/misc/root/default.nix` since the Nixpkgs 22.11 branch-off.

Update: `bin/rootcint` turns out to be identical to `bin/rootcling`. Maybe it's there just to be backward compatible.
