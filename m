From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages*: fix paths to libcxx-0001-musl-hacks.patch
Date: Thu, 15 Apr 2021 10:52:48 +0000
Message-ID: <119527.c820330306@nixpkgs.nixlore.dev>
In-Reply-To: <119527@nixpkgs.nixlore.dev>
References: <119527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119527#issuecomment-820330306
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the locale changes would only become obvious when looking at a downstream build? I don't know if anything in libcxx itself depends on `<locale>`
