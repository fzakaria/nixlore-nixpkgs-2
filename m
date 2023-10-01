From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages: extend cc-wrapper and rewrite cudaStdenv to properly solve libstdc++ issues
Date: Sun, 01 Oct 2023 05:10:30 +0000
Message-ID: <226165.c1741961089@nixpkgs.nixlore.dev>
In-Reply-To: <226165@nixpkgs.nixlore.dev>
References: <226165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226165#issuecomment-1741961089
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, is there any quick-and-dirty way to fix this? Just to get something workable while we wait for a "proper" fix.

For example, would it be possible to just patch/`.override` cuda and/or `nvcc` to use `gcc12` and "rebuild the world" or would that not work.
