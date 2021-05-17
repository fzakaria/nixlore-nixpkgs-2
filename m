From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: macemu/sheepshaver: "You don't have ANSI C header files."
Date: Mon, 17 May 2021 18:32:30 +0000
Message-ID: <116615.c842541572@nixpkgs.nixlore.dev>
In-Reply-To: <116615@nixpkgs.nixlore.dev>
References: <116615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116615#issuecomment-842541572
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Look to https://gcc.gnu.org/onlinedocs/gcc/Developer-Options.html https://gcc.gnu.org/onlinedocs/gcc/Preprocessor-Options.html#Preprocessor-Options for explanations of the `-d<letter>` flags.

`gcc -v --help` is not very helpful and just says: `-d[letters] Enable dumps from specific passes of the compiler`.
