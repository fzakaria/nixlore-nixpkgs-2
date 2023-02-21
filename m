From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openmm
Date: Tue, 21 Feb 2023 10:16:45 +0000
Message-ID: <216577.c1438214761@nixpkgs.nixlore.dev>
In-Reply-To: <216577@nixpkgs.nixlore.dev>
References: <216577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216577#issuecomment-1438214761
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I am pretty the gfortran wrapper does. Simply doing `nix shell nixpkgs#gfortran` gives me g++ and gcc. But I am afraid to touch anything involving the compiler wrappers in nixpkgs :sweat_smile: 

But this would explain something. The compilation error happens definitely in the cpp files, not in Fortran sources.
