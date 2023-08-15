From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsCross.aarch64-multiplatform.gcc13 (and other cross-builds) fail to build due to gcc version mismatch
Date: Tue, 15 Aug 2023 09:00:40 +0000
Message-ID: <244871.c1678622337@nixpkgs.nixlore.dev>
In-Reply-To: <244871@nixpkgs.nixlore.dev>
References: <244871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244871#issuecomment-1678622337
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The permanent, automatic fix for this is https://github.com/NixOS/nixpkgs/pull/249301

It's still a bit WIP and I need to test it more, but it's pretty close.
