From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypy3: 7.3.5 -> 7.3.7
Date: Tue, 30 Nov 2021 20:56:22 +0000
Message-ID: <147875.c983013266@nixpkgs.nixlore.dev>
In-Reply-To: <147875@nixpkgs.nixlore.dev>
References: <147875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147875#issuecomment-983013266
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pypy versions do not match python versions. See https://www.pypy.org/download_advanced.html

> We provide pre-compiled binaries for many platforms and OSes:
>
> * the Python2.7 compatible release — PyPy2.7 v7.3.6
> * the Python3.7 compatible release — PyPy3.7 v7.3.7
> * the Python3.8 compatible release — PyPy3.8 v7.3.7

it seems like 7.3.6 is the last one to support Python 2 which makes sense why the tests would be failing. What is the best way forward here? Maintain both 7.3.6 and 7.3.7?
