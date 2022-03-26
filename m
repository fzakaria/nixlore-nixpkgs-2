From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis-plus-plus: init at 1.3.3
Date: Sat, 26 Mar 2022 11:23:40 +0000
Message-ID: <162641.c1079665872@nixpkgs.nixlore.dev>
In-Reply-To: <162641@nixpkgs.nixlore.dev>
References: <162641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162641#issuecomment-1079665872
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding this I wasn't sure what the standard way to support static pkgs is, redis-plus-plus has cmake flags `-DREDIS_PLUS_PLUS_BUILD_STATIC=OFF` and `-DREDIS_PLUS_PLUS_BUILD_SHARED=OFF` which can be used to toggle which is built. Should I do what boost does and allow overriding to specify which to build

Maybe we can cargo cult https://github.com/NixOS/nixpkgs/blob/5386faf8b3970eda8e7e0d3760774be2f24869ce/pkgs/development/compilers/llvm/14/libcxxabi/default.nix#L4
