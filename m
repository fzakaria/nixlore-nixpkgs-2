From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] julia: init julia_16
Date: Tue, 06 Apr 2021 12:31:57 +0000
Message-ID: <118000.c814082252@nixpkgs.nixlore.dev>
In-Reply-To: <118000@nixpkgs.nixlore.dev>
References: <118000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118000#issuecomment-814082252
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue 06 Apr 2021, Michael Raskin wrote:
> 
> For the record: numerical precision tests need some care to figure out whether they are an upstream problem with over-constraining the exact answer expected. I think it is fine to merge the version that has not improvement over 1.5 in terms of testing (although of course it would be nice to run at least some of the «discrete» tests). On the other hand, if a build with separate LLVM is almost done, maybe it is better to just merge it once it's ready.

For my own attempt I have actually not encountered any numerical issues, but there were a heap of failures related to all parts of the standard library – you can see those in @samuela’s logs as well if you ignore the numerical failures. One error left at this point for my expression, so hopefully it will not be long now.
