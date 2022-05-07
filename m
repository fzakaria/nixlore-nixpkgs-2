From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mathematica: add CUDALink support
Date: Sat, 07 May 2022 02:14:51 +0000
Message-ID: <164333.c1120111938@nixpkgs.nixlore.dev>
In-Reply-To: <164333@nixpkgs.nixlore.dev>
References: <164333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164333#issuecomment-1120111938
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It sounded strange because it wasn't the solution. I have to try more. >_<
>
> What do you mean? Have you tried `ln -s /run/opengl-driver/lib/libcuda.so $out/lib/` as @samuela suggested?

It means Mathematica most probably didn't load libraries as I guessed it would. Creating the symlink worked, of course, but `CUDAQ` did not yet.
