From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: 10 -> 11 on x86-64_darwin
Date: Sun, 10 Apr 2022 08:17:29 +0000
Message-ID: <168093.c1094214852@nixpkgs.nixlore.dev>
In-Reply-To: <168093@nixpkgs.nixlore.dev>
References: <168093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168093#issuecomment-1094214852
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can be merged directly into `master` once https://github.com/NixOS/nixpkgs/commit/074b441ccc07988061f5deccb9e2f2d052999695 hits it since darwin stdenv uses clang not gcc, so gcc changes don't affect much.
