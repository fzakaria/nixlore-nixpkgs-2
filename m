From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: aarch64-linux: gcc9 -> gcc12
Date: Wed, 08 Feb 2023 06:28:43 +0000
Message-ID: <207135.c1422082382@nixpkgs.nixlore.dev>
In-Reply-To: <207135@nixpkgs.nixlore.dev>
References: <207135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207135#issuecomment-1422082382
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> _Maybe_ current `staging-next`. There's updated binutils where it feels like some of the new features might become useful in future: https://lists.gnu.org/archive/html/info-gnu/2023-01/msg00003.html (I mean, when we enable stuff in stdenv, it can be cumbersome if bootstrap versions don't support it.)

Rebuilt against https://github.com/NixOS/nixpkgs/commit/7244b4babe85d158883c3bf949abf7947a050f38.
