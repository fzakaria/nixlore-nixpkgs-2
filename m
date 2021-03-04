From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode requires both gtk2 and gtk3 while the binary needs only gtk3
Date: Thu, 04 Mar 2021 13:49:53 +0000
Message-ID: <115033.c790631156@nixpkgs.nixlore.dev>
In-Reply-To: <115033@nixpkgs.nixlore.dev>
References: <115033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115033#issuecomment-790631156
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm yeah, I removed `gtk2` and `libsecret` from `generic.nix`, and both vscode and vscodium seem to still run fine. Not sure where the gconf/dconf thing is determined, possibly that that's an Atom issue
