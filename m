From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: rename 1000101 to b1000101
Date: Wed, 10 Jun 2020 13:26:36 +0000
Message-ID: <90029.c642008366@nixpkgs.nixlore.dev>
In-Reply-To: <90029@nixpkgs.nixlore.dev>
References: <90029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90029#issuecomment-642008366
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Alternately, we could explicitly use `maintainers."1000101"`.
> 
> It also feels like a good reason to support attrsets in `meta.maintainers` so that we can do `meta.maintainers = { inherit (lib.maintainers) "1000101"; };`.

That's how I've been doing it so far. I forgot to fix those 3 instances where I used it incorrectly (2 due to lack of knowledge, 1 that's in tests is totally my fault). Had it on my list, but forgot to open PR - sorry about that.
