From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_*.clang: bind linker on compiling clang
Date: Thu, 02 Nov 2023 09:59:44 +0000
Message-ID: <220595.c1790416588@nixpkgs.nixlore.dev>
In-Reply-To: <220595@nixpkgs.nixlore.dev>
References: <220595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220595#issuecomment-1790416588
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Holy smokes these treewide operations on `clang` are hard to review... the same diff repeated 12 times, and you just sorta cross your fingers and hope they aren't slightly different from each other. Y'all really should consider pulling a #249707 on `clang`.

@rrbutani tried… It was hard because we need to unify all changes first :(
