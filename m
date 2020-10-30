From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] deeptools,tebreak,python3Packages.cnvkit,python3Packages.HTSeq: Fix test
Date: Fri, 30 Oct 2020 09:47:09 +0000
Message-ID: <102140.c719452915@nixpkgs.nixlore.dev>
In-Reply-To: <102140@nixpkgs.nixlore.dev>
References: <102140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102140#issuecomment-719452915
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 102140` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages failed to build:

- deeptools
- python27Packages.HTSeq
- python37Packages.HTSeq
- python37Packages.cnvkit
- python38Packages.HTSeq
- python38Packages.cnvkit
- tebreak

Building currently fails because tests in pysam fail which should be resolved with #100814.
