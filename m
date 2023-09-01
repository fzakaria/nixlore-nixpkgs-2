From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] arrow-cpp: 12.0.1 -> 13.0.0
Date: Fri, 01 Sep 2023 07:10:00 +0000
Message-ID: <252624.c1702277432@nixpkgs.nixlore.dev>
In-Reply-To: <252624@nixpkgs.nixlore.dev>
References: <252624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252624#issuecomment-1702277432
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Strangely enough, `dask` fails for me with:
> 
> ```
> > FAILED dask/dataframe/tests/test_multi.py::test_concat_categorical[True-False-True] - AssertionError: Series are different
> > FAILED dask/dataframe/tests/test_multi.py::test_concat_categorical[False-False-True] - AssertionError: Series are different
> ```
> 
> [It seems upstream has similar observations](https://github.com/dask/dask/issues/10347#issuecomment-1589683941).
> 
> This could be related to an optimized codepath in arrow that is only used on certain hardware. Can you tell me what CPU Model you used for the review?

`13th Gen Intel® Core™ i7-13700K × 24`
