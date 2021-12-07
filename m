From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (luksroot.nix) Add an option to request a pin when unlocking FIDO2 authenticator
Date: Tue, 07 Dec 2021 22:12:16 +0000
Message-ID: <141824.c988298832@nixpkgs.nixlore.dev>
In-Reply-To: <141824@nixpkgs.nixlore.dev>
References: <141824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141824#issuecomment-988298832
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR #149241 solves this same problem, however in #149241, the device PIN is stored under `/crypt-ramfs/passphrase`, which can then be reused by other luks devices if `boot.initrd.luks.reusePassphrases` is true.
