From: "ryanmartel" <ryanmartel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Postman doesn't launch after login
Date: Thu, 21 Sep 2023 05:31:48 +0000
Message-ID: <254325.c1728880276@nixpkgs.nixlore.dev>
In-Reply-To: <254325@nixpkgs.nixlore.dev>
References: <254325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254325#issuecomment-1728880276
X-GitHub-Login: ryanmartel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone else who runs into this problem. In addition to the above, Postman requires openssl1.1 to generate `postman-proxy-ca.crt`. First delete `~/.config/Postman` then start postman within a nix-shell with `openssl_1_1` to generate the cert. afterwards you can run Postman normally.
