From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `bootstrapFiles` should be updated periodically to avoid arcane bugs in stale binaries
Date: Tue, 12 Sep 2023 13:26:56 +0000
Message-ID: <253713.c1715725181@nixpkgs.nixlore.dev>
In-Reply-To: <253713@nixpkgs.nixlore.dev>
References: <253713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253713#issuecomment-1715725181
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I know that some people in the community would prefer to go the other way and reduce the binaries as much as possible. ([quick example](https://guix.gnu.org/en/blog/2023/the-full-source-bootstrap-building-from-source-all-the-way-down/))
> 
> However as it is now, making the bootstrap sequence much longer would make it very painful to change some parts like stdenv's `setup.sh`, even if the early bootstrap phases don't need them. If people are interested in that, I think we'd need to do those steps "separately"... basically like an independent method of producing good-enough tools that would then be plugged into our current bootstrapping instead of the binaries.

It'll eventually be done once minimal-bootstrap is ready https://github.com/NixOS/nixpkgs/pull/227914
