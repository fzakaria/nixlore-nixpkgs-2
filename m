From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R: fails on aarch64-darwin with BLAS compile error
Date: Thu, 10 Feb 2022 05:21:42 +0000
Message-ID: <158730.c1034504925@nixpkgs.nixlore.dev>
In-Reply-To: <158730@nixpkgs.nixlore.dev>
References: <158730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158730#issuecomment-1034504925
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timokau, @omasanori, @collares, @jbedo, and raskin, you all are listed as maintainers, apologies if I'm not supposed to tag you.

Have any of you seen this behavior or have any ideas of any easy fix besides special-casing `aarch64-darwin` and downloading the pre-built? I'm not familiar enough with what linking looks like on macOS to know what I'd need to change to get things working with the arm64 files they provide.
