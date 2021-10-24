From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc11: 11.1.0 -> 11.2.0
Date: Sun, 24 Oct 2021 18:05:37 +0000
Message-ID: <142684.c950368081@nixpkgs.nixlore.dev>
In-Reply-To: <142684@nixpkgs.nixlore.dev>
References: <142684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142684#issuecomment-950368081
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The rebuild amount is surprisingly high to me

* 2648 packages depend on `numpy` (which in turn depends on `gfortran`, supplied by `gcc`)
* 7215 packages depend on `ghc` (which in turn depends on binary `ghc`, which depends on `gcc`)
