From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Thu, 25 Feb 2021 07:12:32 +0000
Message-ID: <105026.c785671775@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-785671775
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/bobrik/nixpkgs/commit/467aaa7ad17 makes `pinentry_mac` compile on both aarch64 and x86_64 on top of this branch, but I cannot make a standalone PR, because it depends on `stdenv.targetPlatform.darwinArch`. It should fix `gnupg` and allow its dependents to progress.
