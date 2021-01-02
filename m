From: "mexisme" <mexisme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3packages.sip: 4.19.24 -> 5.5.0.dev2010041444
Date: Sat, 02 Jan 2021 07:20:22 +0000
Message-ID: <100129.c753442340@nixpkgs.nixlore.dev>
In-Reply-To: <100129@nixpkgs.nixlore.dev>
References: <100129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100129#issuecomment-753442340
X-GitHub-Login: mexisme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > We cannot have multiple versions of sip in `python-packages.nix`, because it may cause conflicts.
> 
> Is that true? It looks like at least Arch, Debian and Fedora includes both, which makes me think that sip5 is not backwards compatible with sip4 (can be checked quickly at https://pkgs.org/).

Does it matter that sip4 is no longer supported by upstream?
I feel like an unsupported version should not be the default, though.
