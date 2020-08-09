From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numpy: add hypothesis to checkInputs
Date: Sun, 09 Aug 2020 06:51:49 +0000
Message-ID: <94989.c671015203@nixpkgs.nixlore.dev>
In-Reply-To: <94989@nixpkgs.nixlore.dev>
References: <94989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94989#issuecomment-671015203
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know whether we should run hypothesis tests in Nixpkgs. Hypothesis tests are by itself very useful, but typically take up quite some more time and we have to consider resources in Nixpkgs. Tests in Nixpkgs are mostly to see that "are things still working" after packaging.
> 
> Being complete dependencies-wise is a good thing though. Note that hypothesis tests can easily be disabled with `pytest -m "not hypothesis"`. So, let's see how it turns out.

I see, thanks! The tests do run pretty fast on my machine though (74s on a Ryzen 3700X), didn't check what portion are hypothesis-based tests.
