From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dgraph: 1.0.17 -> 20.03.3
Date: Sun, 07 Jun 2020 08:43:29 +0000
Message-ID: <89642.c640178591@nixpkgs.nixlore.dev>
In-Reply-To: <89642@nixpkgs.nixlore.dev>
References: <89642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89642#issuecomment-640178591
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think building with make might cause issues with the git revision flags

It seems fine? It does complain that `git` isn't available during the build but we're using `BUILD_VERSION` which is passed through to ldflags.

https://github.com/dgraph-io/dgraph/blob/v20.03.3/Makefile
https://github.com/dgraph-io/dgraph/blob/v20.03.3/dgraph/Makefile
