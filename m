From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] igraph: 0.8.5 -> 0.9.1
Date: Thu, 25 Mar 2021 15:21:55 +0000
Message-ID: <117512.c806940107@nixpkgs.nixlore.dev>
In-Reply-To: <117512@nixpkgs.nixlore.dev>
References: <117512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117512#issuecomment-806940107
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I included a patch to fix the paths in `igraph.pc`.

`python-igraph`'s tests fail with
```
Fatal error at src/core/error.c:252 : Corrupt finally stack: trying to pop 1 element(s) when only 0 left.
```
