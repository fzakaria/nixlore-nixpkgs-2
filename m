From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkShell broken when no nixpkgs flake or in NIX_PATH, and system's bash < 4.4
Date: Thu, 20 Jan 2022 09:28:21 +0000
Message-ID: <155706.c1017277137@nixpkgs.nixlore.dev>
In-Reply-To: <155706@nixpkgs.nixlore.dev>
References: <155706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155706#issuecomment-1017277137
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you want to add a guard for bash version 4 ?

Yes I think that would be enough, and maybe move this after the bash version >=4 check.
The option have been added in 4.4 ([ref](https://github.com/bminor/bash/blob/9439ce094c9aa7557a9d53ac7b412a23aa66e36b/CHANGES#L1771)), not sure how to test for this, maybe there's a way to check if the option exists?

I'm not familiar with making large-impact changes like this on stdenv, so i would prefer not to do/try it..
