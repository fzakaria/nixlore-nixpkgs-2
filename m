From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] modules-closure.sh: rewrite to use modinfo + small rust program
Date: Sat, 30 Jan 2021 11:47:08 +0000
Message-ID: <109094.c770199934@nixpkgs.nixlore.dev>
In-Reply-To: <109094@nixpkgs.nixlore.dev>
References: <109094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109094#issuecomment-770199934
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> wrt. cross compiling, am I correct that putting the rust helper in a proper package and using `buildRustPackage` will fix the issue (then I will just do that)?

I would prefer `buildRustPackage` because than you can also build the tool without having to rebuild nixos. **UPDATE** Nevermind this is already a package. Than what @samueldr says.
