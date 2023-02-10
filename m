From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dnspython: checks fail with CERTIFICATE_VERIFY_FAILED when using optimized python
Date: Fri, 10 Feb 2023 20:28:16 +0000
Message-ID: <215710.c1426305500@nixpkgs.nixlore.dev>
In-Reply-To: <215710@nixpkgs.nixlore.dev>
References: <215710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215710#issuecomment-1426305500
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce the build failure with your flake.
It builds just fine with `nix build .#dnspython`
