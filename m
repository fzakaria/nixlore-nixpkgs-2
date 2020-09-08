From: "golddranks" <golddranks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: coreutils 8.31 tests don't pass on AArch64 musl build
Date: Tue, 08 Sep 2020 06:29:10 +0000
Message-ID: <97351.c688647104@nixpkgs.nixlore.dev>
In-Reply-To: <97351@nixpkgs.nixlore.dev>
References: <97351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97351#issuecomment-688647104
X-GitHub-Login: golddranks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing that I learned afterwards: pkgsMusl isn't meant for building static binaries with musl, but rather dynamic. Running the build with pkgsStatic succeeds.
