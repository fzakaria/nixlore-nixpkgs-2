From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Wed, 10 Feb 2021 07:37:38 +0000
Message-ID: <105026.c776509341@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-776509341
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* https://github.com/bobrik/nixpkgs/commit/d2c64b37456a7cf7d762f3fd759355700b4c8cde fixes `llvmPackages_11.openmp`
* https://github.com/bobrik/nixpkgs/commit/adcdc36dd3e89b0155b77596691f3add49ad5a77 defaults `llvmPackages` to `llvmPackages_11` on `aarch64-darwin`, which sounds like the right choice

@thefloweringash let me know if I should open PRs against your repo going forward, instead of posting links here.
