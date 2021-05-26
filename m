From: "implr" <implr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockroachdb: 20.1.8 -> {20.1.17, 20.2.14, 21.1.7}
Date: Wed, 26 May 2021 18:21:42 +0000
Message-ID: <124378.c849014845@nixpkgs.nixlore.dev>
In-Reply-To: <124378@nixpkgs.nixlore.dev>
References: <124378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124378#issuecomment-849014845
X-GitHub-Login: implr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah ideally we'd have something like postgres, with multiple explicitly versioned packages. I didn't want to totally refactor this package, but I guess this has to be done.
BTW, cockroach <v21 officially doesn't support building with go >1.13, but that has been dropped from nixpkgs already. It does build though, they were just concerned with some timer performance issues.
