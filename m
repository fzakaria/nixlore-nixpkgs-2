From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Sat, 07 Jan 2023 11:36:17 +0000
Message-ID: <201859.c1374450500@nixpkgs.nixlore.dev>
In-Reply-To: <201859@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1374450500
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we want to bootstrap from a binary I think it should be done using a binary produced from Nixpkgs, like we do for stdenv, because we know how it is produced. And that can be done using a pypy binary or a cpython2 binary, either way.

We could, but we also bootstrap from non-nixpkgs binaries from a lot of other ecosystems. Go(!!), Rust(!) and SBCL all seem to use binaries from upstream to bootstrap.

Could we get #209100 as-is and discuss bootstrapping improvements in nixpkgs in a separate issue?
