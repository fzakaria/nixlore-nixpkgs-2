From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] pythonPackages: removes Python2 broken packages
Date: Tue, 19 Oct 2021 19:39:30 +0000
Message-ID: <141794.c947046977@nixpkgs.nixlore.dev>
In-Reply-To: <141794@nixpkgs.nixlore.dev>
References: <141794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141794#issuecomment-947046977
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please put all the commits that move packages to python3 into extra PRs.

Hello @SuperSandro2000 

I have only fixed package `plover` for Python3 and it's already a separate commit.
This PR is mostly about removing packages or marking as broken packages.
First commit (`pythonPackages: remove python2 broken packages`) is a compilation of the removal of all Python 2 broken packages. All other commits were packages that depended on any of these packages. And were also broken by extension.
