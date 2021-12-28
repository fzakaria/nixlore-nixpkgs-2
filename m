From: "polykernel" <polykernel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/attrset: various function optimizations
Date: Tue, 28 Dec 2021 02:31:11 +0000
Message-ID: <152392.c1001836962@nixpkgs.nixlore.dev>
In-Reply-To: <152392@nixpkgs.nixlore.dev>
References: <152392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152392#issuecomment-1001836962
X-GitHub-Login: polykernel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not believe these are breaking changes, the function signatures remain unchanged except that eta abstraction is removed(only argument that can be curried are removed). Please correct me if I am wrong.
