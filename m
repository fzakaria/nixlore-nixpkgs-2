From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix depends on openssl.bin
Date: Wed, 28 Apr 2021 09:17:48 +0000
Message-ID: <120948.c828296945@nixpkgs.nixlore.dev>
In-Reply-To: <120948@nixpkgs.nixlore.dev>
References: <120948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120948#issuecomment-828296945
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's by design.

https://github.com/NixOS/nixpkgs/blob/3bed46e4b91ec1c55bd614ca818dac0bdb0dda01/pkgs/build-support/setup-hooks/multiple-outputs.sh#L167-L199
