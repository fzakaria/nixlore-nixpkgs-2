From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.xxx with Rust requires to recompile rustc
Date: Thu, 28 Sep 2023 00:16:55 +0000
Message-ID: <207435.c1738269721@nixpkgs.nixlore.dev>
In-Reply-To: <207435@nixpkgs.nixlore.dev>
References: <207435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207435#issuecomment-1738269721
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A relevant comment was left by @yu-re-ka here: https://github.com/NixOS/nixpkgs/pull/176694#issuecomment-1720737310

> That a rustc derivation appears in the list is to be expected. Within that derivation is should only build the std lib though.

Are you saying that this issue here cannot be fixed? There really is no way to statically compile Rust with the same compiler build as for dynamic compilation?
