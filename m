From: "ndl" <ndl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jaxlib: fixed build with newer bazel version
Date: Fri, 15 Apr 2022 06:54:03 +0000
Message-ID: <168716.c1099901387@nixpkgs.nixlore.dev>
In-Reply-To: <168716@nixpkgs.nixlore.dev>
References: <168716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168716#issuecomment-1099901387
X-GitHub-Login: ndl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `dm-haiku` error is unrelated to `bazel` upgrade: I've seen it before the upgrade and this is exactly why I disabled the corresponding tests in https://github.com/NixOS/nixpkgs/pull/168545, while `jaxlib` was still building fine.
