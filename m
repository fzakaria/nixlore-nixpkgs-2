From: "chivay" <chivay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Enable PIE by default
Date: Wed, 22 Jan 2025 21:16:46 +0000
Message-ID: <252310.c2608288116@nixpkgs.nixlore.dev>
In-Reply-To: <252310@nixpkgs.nixlore.dev>
References: <252310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252310#issuecomment-2608288116
X-GitHub-Login: chivay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some packages even fail due to `clang: error: argument unused during compilation: '-pie' [-Werror,-Wunused-command-line-argument]`, so it certainly needs to be addressed. `pkgs/build-support/cc-wrapper/add-hardening.sh` already has some logic to detect `-shared`, so I'm not sure what the right fix would be.

@FliegendeWurst could you give an example of a failing package?
