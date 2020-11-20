From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell builds do not always build/source test dependencies
Date: Fri, 20 Nov 2020 06:11:49 +0000
Message-ID: <104349.c730875823@nixpkgs.nixlore.dev>
In-Reply-To: <104349@nixpkgs.nixlore.dev>
References: <104349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104349#issuecomment-730875823
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at similar code for `doBenchmark` (added by @cdepillabout) `doBenchmark` has to be specifically requested by the user.

Why isn't `doBenchmark` always turned on like I suggest `doCheck` is above, would it make any difference to always enable it?
