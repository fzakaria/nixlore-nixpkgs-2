From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl-modules: set PERL_HASH_SEED=0
Date: Mon, 11 Oct 2021 02:04:04 +0000
Message-ID: <141083.c939616928@nixpkgs.nixlore.dev>
In-Reply-To: <141083@nixpkgs.nixlore.dev>
References: <141083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141083#issuecomment-939616928
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems like a reasonable approach during the build and check phases:
- https://reproducible-builds.org/docs/stable-outputs/
- https://metacpan.org/pod/perlsec#Algorithmic-Complexity-Attacks

Cc: @zakame
