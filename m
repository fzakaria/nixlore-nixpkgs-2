From: "ggreif" <ggreif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_11: 11.0.0rc5 -> 11.0.0, enable on Darwin
Date: Wed, 14 Oct 2020 15:19:43 +0000
Message-ID: <99984.c708473803@nixpkgs.nixlore.dev>
In-Reply-To: <99984@nixpkgs.nixlore.dev>
References: <99984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99984#issuecomment-708473803
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DieGoldeneEnte yes that test should be `true`. It is `true`. So this is a standalone build in a monorepo-layout source.
Darwin looks for a `Python3` and doesn't find it. But on my machine it finds some `Python2` in a framework, thus it can proceed. It would break in a sandbox.

I am making `python3` mandatory now.
