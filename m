From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdal: 2.2.0 -> 2.3.0
Date: Tue, 17 Aug 2021 17:30:13 +0000
Message-ID: <134436.c900494279@nixpkgs.nixlore.dev>
In-Reply-To: <134436@nixpkgs.nixlore.dev>
References: <134436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134436#issuecomment-900494279
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 1 package failed to build:
> 
> * [pdal](https://gist.github.com/802b3a9d3e399dcff0812e972c1a5e33)

This fails on `aarch64` because of dependency `netcdf`'s test failure unrelated to this PR: https://github.com/NixOS/nixpkgs/issues/115788#issuecomment-900491175
