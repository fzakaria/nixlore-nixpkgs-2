From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchMvnDeps: init
Date: Wed, 20 Sep 2023 05:45:06 +0000
Message-ID: <256176.c1727008430@nixpkgs.nixlore.dev>
In-Reply-To: <256176@nixpkgs.nixlore.dev>
References: <256176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256176#issuecomment-1727008430
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is the output 100% reproducible on
> 
> * darwin vs. linux
> * x86_64 vs. aarch64
> * across multiple runs / time
> * with new maven versions?

Yes, it should be. The build of my test project lemminx gives reproducible hashes on aarch64-darwin, x86_64-darwin and aarch64-linux. I will also use ofborg to test on x86_64-linux using this pr https://github.com/NixOS/nixpkgs/pull/256243.

Is there any other way to test this? The not-reproducible case is of course much easier to test because it only needs to be shown once.
