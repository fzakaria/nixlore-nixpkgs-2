From: "InternetUnexplorer" <InternetUnexplorer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_rocm.llvm: don't build shared libs
Date: Tue, 15 Mar 2022 17:59:04 +0000
Message-ID: <163698.c1068288412@nixpkgs.nixlore.dev>
In-Reply-To: <163698@nixpkgs.nixlore.dev>
References: <163698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163698#issuecomment-1068288412
X-GitHub-Login: InternetUnexplorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It probably makes sense to link mesas llvm statically too, apparently there exist games that link to llvm, which then fails for the same reason (two different llvm versions, one from the game, one from mesa) (mentioned by a mesa developer here: https://www.jlekstrand.net/jason/blog/2022/01/in-defense-of-nir/).

That's really interesting! I wouldn't really feel comfortable making that decision though, since a) it's used by a ton of people and b) I've personally never encountered any issues like that before. Do any other distros link it statically?
