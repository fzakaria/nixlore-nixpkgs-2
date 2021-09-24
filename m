From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: sygnal
Date: Fri, 24 Sep 2021 12:58:13 +0000
Message-ID: <137092.c926604474@nixpkgs.nixlore.dev>
In-Reply-To: <137092@nixpkgs.nixlore.dev>
References: <137092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137092#issuecomment-926604474
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For tests, [`pushkin`](https://github.com/Nordeus/pushkin) and [`hyper`](https://github.com/python-hyper/hyper/) dependencies are blocking, it's missing & unmaintained/dead projects. ~~`mypy` needs an update too.~~

I was able to build it without tests. But I need you @Kloenk to try it!

Import `python3Packages.sygnal` from https://github.com/superherointj/nixpkgs/tree/package-pythonPackages.sygnal-0.10.1

@Kloenk I need your feedback here. Is it working for you?
Only after you confirm I can propose a PR with tests disabled (after `jaeger-client` #139316 is merged).
