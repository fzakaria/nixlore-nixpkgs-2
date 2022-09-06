From: "yipengsun" <yipengsun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: populate ROOT_INCLUDE_PATH via the setupHook
Date: Tue, 06 Sep 2022 01:18:13 +0000
Message-ID: <189926.c1237562085@nixpkgs.nixlore.dev>
In-Reply-To: <189926@nixpkgs.nixlore.dev>
References: <189926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189926#issuecomment-1237562085
X-GitHub-Login: yipengsun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, does this mean all C++ libraries listed in a nix-shell will be picked up by the ROOT interpreter? For example if I list `boost` as part of the `buildInputs` for my nix-shell, ROOT will be able to include boost headers and use them in the interpreter?

I guess `boost` is not a very good example, as it is mostly header-only. For C++ libraries that has a `.so` file, will just populating the `ROOT_INCLUDE_PATH` also make them work?
