From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [suggestion/idea]: would it be better to base not on stdenv but on one that is based on llvm/clang?
Date: Tue, 09 May 2023 09:38:36 +0000
Message-ID: <230829.c1539794245@nixpkgs.nixlore.dev>
In-Reply-To: <230829@nixpkgs.nixlore.dev>
References: <230829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230829#issuecomment-1539794245
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello there!

I am using LLVM's `stdenv`, as can be seen here:

https://github.com/NixOS/nixpkgs/blob/805ff35106cde011000c1ea0be3c9f94054b6ef8/pkgs/top-level/all-packages.nix#L14513-L14515

You're probably right that the `DCMAKE` flags for the compiler aren't necessary, though.
