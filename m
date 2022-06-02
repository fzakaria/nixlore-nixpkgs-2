From: "waldheinz" <waldheinz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Separate static libraries to dev outputs automatically
Date: Thu, 02 Jun 2022 13:23:21 +0000
Message-ID: <164141.c1144860394@nixpkgs.nixlore.dev>
In-Reply-To: <164141@nixpkgs.nixlore.dev>
References: <164141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164141#issuecomment-1144860394
X-GitHub-Login: waldheinz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For LLVM in particular I recently did this:

https://github.com/NixOS/nixpkgs/commit/1748887ff2353a16806a46dc27fb603981a047d5

But I agree that a generic solution would be nice, I started hacking on a hook doing just that but patching the cmake target files is not trivial.
