From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix installer updates shell profiles for the wrong user
Date: Wed, 31 Aug 2022 20:09:42 +0000
Message-ID: <189043.c1233372132@nixpkgs.nixlore.dev>
In-Reply-To: <189043@nixpkgs.nixlore.dev>
References: <189043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189043#issuecomment-1233372132
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @samuela , do you happen to have any context logs from around the warning, to help me narrow down which of the script actions is happening when the warning is produced?

Yeah, I imagine that I would still have the logs somewhere. Where are the logs located?

> @samuela Does this location look right to you?

I'm not 100% sure, but here is the context I see when running the installer:
```
...
---- sudo execution ------------------------------------------------------------
I am executing:

    $ sudo /nix/store/nmq5zcd93qb1yskx42rs910ff0247nn2-nix-2.11.0/bin/nix-store --load-db

to load data for the first time in to the Nix Database

warning: $HOME ('/home/sam.ainsworth') is not owned by you, falling back to the one defined in the 'passwd' file ('/root')
      Just finished getting the nix database ready.

~~> Setting up shell profiles: /etc/bashrc /etc/profile.d/nix.sh /etc/zshrc /etc/bash.bashrc /etc/zsh/zshrc

---- sudo execution ------------------------------------------------------------
...
```
