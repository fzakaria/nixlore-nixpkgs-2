From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] trivial-builders: replace writeReferencesToFile with writeClosure
Date: Sat, 09 Dec 2023 18:10:49 +0000
Message-ID: <178717.c1848603699@nixpkgs.nixlore.dev>
In-Reply-To: <178717@nixpkgs.nixlore.dev>
References: <178717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178717#issuecomment-1848603699
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that #204462 is merged, I refined the all-references part of `tests.trivial-builders.references`.

I also added two package tests `tests.trivial-builders.writeMultipleReferencesToFile-single` and `tests.trivial-builders.writeMultipleReferencesToFile-mixed` that doesn't require Linux VM instances to run. They compare the result of `writeMultipleReferencesToFile` with that of `writeReferencesToFile`. They are inspired by `tests.trivial-builders-writeStringReferencesToFile`.
