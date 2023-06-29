From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] prefetch-npm-deps: use isahc instead of ureq
Date: Thu, 29 Jun 2023 12:51:48 +0000
Message-ID: <240419.c1613129692@nixpkgs.nixlore.dev>
In-Reply-To: <240419@nixpkgs.nixlore.dev>
References: <240419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240419#issuecomment-1613129692
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I found it still have connection errors. https://user-images.githubusercontent.com/20698483/249667230-e8ea6969-f090-4b67-bc2b-9c89020851b7.png
>
> Oh heck, I thought I got the TLS stuff working :( Can you share the command you ran or the derivation to get that? Also can you try it from my `tmp/feature/prefetch-npm-deps-isahc` branch with the `RUST_LOG=trace` environment variable set and share those logs?

I just run the `passthru.tests`. And I think it's caused by the unstable network, not really TLS problem.
