From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ripgrep: PCRE2 is not available in this build of ripgrep
Date: Mon, 27 Jul 2020 10:30:18 +0000
Message-ID: <91928.c664285650@nixpkgs.nixlore.dev>
In-Reply-To: <91928@nixpkgs.nixlore.dev>
References: <91928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91928#issuecomment-664285650
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was correctly fixed in #93128 and it's available in `nixpkgs-unstable`.

Updating the `nixpkgs` channel and `nix-env --upgrade --always ripgrep` should get the fixed version.
