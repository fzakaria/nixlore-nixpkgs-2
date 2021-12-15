From: "simonchatts" <simonchatts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: SSL peer certificate or SSH remote key was not OK (60)
Date: Wed, 15 Dec 2021 20:35:40 +0000
Message-ID: <147992.c995193642@nixpkgs.nixlore.dev>
In-Reply-To: <147992@nixpkgs.nixlore.dev>
References: <147992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147992#issuecomment-995193642
X-GitHub-Login: simonchatts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok - to be clear, setting `NIX_SSL_CERT_FILE=/etc/ssl/cert.pem` [as you install nix](https://nixos.org/manual/nix/stable/installation/env-variables.html#nix_ssl_cert_file) is probably best.

(Note that at least on my version of macOS, you want the `/etc/ssl/cert.pem` path in my example, not the dummy cert path `/etc/ssl/my-certificate-bundle.crt` in the linked documentation, but you can check that file exists for you.)

If you've already tried that, then you could try [modifying the running install](https://nixos.org/manual/nix/stable/installation/env-variables.html#nix_ssl_cert_file-with-macos-and-the-nix-daemon) but I've never done that myself.
