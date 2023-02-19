From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build environment variables size reaching ARG_MAX limit on musl
Date: Sun, 19 Feb 2023 19:33:15 +0000
Message-ID: <217075.c1436072726@nixpkgs.nixlore.dev>
In-Reply-To: <217075@nixpkgs.nixlore.dev>
References: <217075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217075#issuecomment-1436072726
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> NIX_CFLAGS_COMPILE is not correctly set with structuredAttrs, thus the build fails.

https://github.com/NixOS/nixpkgs/pull/217206
