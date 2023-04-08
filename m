From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] trivial-builders: replace writeReferencesToFile with writeClosure
Date: Sat, 08 Apr 2023 00:58:23 +0000
Message-ID: <178717.c1500748021@nixpkgs.nixlore.dev>
In-Reply-To: <178717@nixpkgs.nixlore.dev>
References: <178717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178717#issuecomment-1500748021
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A temporary store would be neat!

> rather than a shell to prime you can just set jobs to 0

I don't understand this part.

The purpose of `nix-shell -A hello --run exit` is to build all the dependencies before the benchmark. (I originally use sh -c ":" since I wasn't sure if it would be okay not to begin with an executable.)
