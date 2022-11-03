From: "jshholland" <jshholland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakoune-unwrapped: 2021.11.08 -> 2022.10.31
Date: Thu, 03 Nov 2022 13:39:01 +0000
Message-ID: <198836.c1302130282@nixpkgs.nixlore.dev>
In-Reply-To: <198836@nixpkgs.nixlore.dev>
References: <198836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198836#issuecomment-1302130282
X-GitHub-Login: jshholland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [The aarch64 build](https://logs.nix.ci/?key=nixos/nixpkgs.198836&attempt_id=a710a05c-b52a-4438-a82e-1b344af81f0e) looks like a regression, is it caused by C++ 20 & GCC 9?

I suspect so, I've had to override `stdenv` to `gcc10Stdenv` for aarch64-linux since I started building kak from master around commit 513753a2ec9f775ac64a78234cbd87526c052c76
