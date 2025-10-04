From: "rochecompaan" <rochecompaan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: OpenZiti Tunneler
Date: Sat, 04 Oct 2025 12:04:30 +0000
Message-ID: <189696.c3368166377@nixpkgs.nixlore.dev>
In-Reply-To: <189696@nixpkgs.nixlore.dev>
References: <189696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189696#issuecomment-3368166377
X-GitHub-Login: rochecompaan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a working derivation for the latest ziti edge tunneler: https://github.com/rochecompaan/nixdots/blob/main/modules/nixos/opt/ziti-edge-tunnel/package.nix. I haven't contributed a package before, but I'm keen to get this into Nix packages.
Here's my package for the ziti cli: https://github.com/rochecompaan/nixdots/blob/main/modules/nixos/opt/ziti/package.nix

FWIW, the binaries don't work all the way on Nix, because it uses the default location of `/etc/ssl/cert.pem` for the SSL cert bundle whereas Nix puts it as `/etc/ssl/certs/ca-bundle.crt`. See https://openziti.discourse.group/t/how-to-login-using-external-jwt-signer-with-linux-tunneler/5160/31.
