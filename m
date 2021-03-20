From: "gurjeet" <gurjeet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build Guile bindings for GnuTLS package
Date: Sat, 20 Mar 2021 17:25:22 +0000
Message-ID: <117042.c803430008@nixpkgs.nixlore.dev>
In-Reply-To: <117042@nixpkgs.nixlore.dev>
References: <117042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117042#issuecomment-803430008
X-GitHub-Login: gurjeet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whereas if I specify `guile_1_8` in the patch, the command succeeds, as shown below.

I have tried various things to get the 2.2 version to build the Guile bindings, but to no avail.

```
$ nix-env -f ~/dev/NIXPKGS --keep-failed -iA gnutls
.
.
.
stripping (with command strip and flags -S) in /nix/store/laspi84ivrpas91i6w4z12qsadng8z6x-gnutls-3.6.15/lib
patching script interpreter paths in /nix/store/laspi84ivrpas91i6w4z12qsadng8z6x-gnutls-3.6.15
gzipping man pages under /nix/store/f45ry0ja4mbrzi4ccl7vz8d5b98nni45-gnutls-3.6.15-man/share/man/
strip is /nix/store/0cgs9m87lpzmzf0iyznl7rqhjldabas1-cctools-binutils-darwin-949.0.1/bin/strip
patching script interpreter paths in /nix/store/f45ry0ja4mbrzi4ccl7vz8d5b98nni45-gnutls-3.6.15-man
gzipping man pages under /nix/store/i1iz8i57f4czdrbp63dmn3h34vmhi640-gnutls-3.6.15-devdoc/share/man/
strip is /nix/store/0cgs9m87lpzmzf0iyznl7rqhjldabas1-cctools-binutils-darwin-949.0.1/bin/strip
patching script interpreter paths in /nix/store/i1iz8i57f4czdrbp63dmn3h34vmhi640-gnutls-3.6.15-devdoc
building '/nix/store/85d0lgf7dvm87m8dzdybxhc8ij4n81kj-user-environment.drv'...
created 2307 symlinks in user environment
```
