From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuget-to-nix: add support for powershellgallery.com OData API (#190202)
Date: Fri, 09 Sep 2022 15:21:46 +0000
Message-ID: <190219.c1242116407@nixpkgs.nixlore.dev>
In-Reply-To: <190219@nixpkgs.nixlore.dev>
References: <190219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190219#issuecomment-1242116407
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It'd be better if the changes related to the powershell gallery support and the cleanup were separate PRs

I find this code difficult to work with without the cleanup, so they'd be layered PRs if so -- one dependent on the other, and that would potentially add a great deal of latency to the merge process.

On the other hand, I'd be happy to move the cleanup into a separate commit.
