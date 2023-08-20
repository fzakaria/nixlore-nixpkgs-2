From: "MatrixManAtYrService" <MatrixManAtYrService@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make pre-commit use venv's even for `meta` hooks
Date: Sun, 20 Aug 2023 21:15:50 +0000
Message-ID: <241698.c1685398893@nixpkgs.nixlore.dev>
In-Reply-To: <241698@nixpkgs.nixlore.dev>
References: <241698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241698#issuecomment-1685398893
X-GitHub-Login: MatrixManAtYrService
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@anund As far as I can tell, adding PYTHONPATH in `makeWrapperArgs` does the trick, and is a much better solution than the direction I was pursuing.  Thanks again.

I have some pre-commit-related work to do.  I'm going to use this change in that work as a way of testing it a bit more thoroughly, and if I still think it scratches the itch after a few days, I'll mark it ready for review.
