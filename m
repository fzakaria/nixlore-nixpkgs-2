From: "divanorama" <divanorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lispPackages_new: fixed a bunch of packages
Date: Sun, 13 Nov 2022 14:21:35 +0000
Message-ID: <200573.c1312742769@nixpkgs.nixlore.dev>
In-Reply-To: <200573@nixpkgs.nixlore.dev>
References: <200573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200573#issuecomment-1312742769
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 



> Can you try with this commit? [f9e9336](https://github.com/NixOS/nixpkgs/commit/f9e9336207b9a67b65f859783d502f096a27bf8e)
> The issue maybe was in the `$buildPhase` setting the wrong `CL_SOURCE_REGISTRY`

Nice! Works for me on linux&darwin aarch64&x86_64 for `gsll` package
