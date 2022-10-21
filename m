From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R built with MKL computes incorrect results
Date: Fri, 21 Oct 2022 18:50:22 +0000
Message-ID: <104026.c1287325321@nixpkgs.nixlore.dev>
In-Reply-To: <104026@nixpkgs.nixlore.dev>
References: <104026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104026#issuecomment-1287325321
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried on the latest master (R-4.2.1 with MKL) and got the correct result. I think this may be closed but I would be curious to know the explanation for the fixed behavior - was it new R, new MKL, or some changes in how nixpgks generalizes BLAS/LAPACK to use MKL?
