From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: move llvmPackages to depsHostHost
Date: Tue, 30 Nov 2021 05:43:17 +0000
Message-ID: <146583.c982306199@nixpkgs.nixlore.dev>
In-Reply-To: <146583@nixpkgs.nixlore.dev>
References: <146583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146583#issuecomment-982306199
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we implement the missing case in splice.nix and then do this more normally? That is safe and good to backport too.

The former is okay, but adding a new `depsHostHost` to `mesa` would cause a mass rebuild.
I'd consider doing it in another PR targeting `staging` after this.
