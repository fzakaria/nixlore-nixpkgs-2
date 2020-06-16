From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atom: 1.42.0 -> 1.48.0
Date: Tue, 16 Jun 2020 12:14:31 +0000
Message-ID: <90565.c644724879@nixpkgs.nixlore.dev>
In-Reply-To: <90565@nixpkgs.nixlore.dev>
References: <90565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90565#issuecomment-644724879
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package build on x86-64
- [x] executables tested on x86-64 (only for atom, atom-beta, apm, apm-beta, nix-tour and teams)
- [ ] all depending packages build: compilation of hyper-haskell, termius and typora fail (also fail on master)

##### Possible improvements
use a different environment for compiling atom and electron

##### Comments
There is a lot of useless rebuild due to atomEnv also being used to compile electron. It may be a good idea to build electron with it's own environment.
