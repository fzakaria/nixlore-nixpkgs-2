From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: thunderbird fails to build, blocks unstable
Date: Sun, 29 Nov 2020 11:38:55 +0000
Message-ID: <103071.c735379755@nixpkgs.nixlore.dev>
In-Reply-To: <103071@nixpkgs.nixlore.dev>
References: <103071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103071#issuecomment-735379755
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we now have an actual failure on master
cc @lovesegfault  
```
(cd ../../../dist/thunderbird && /nix/store/kvinyiln8yy11grk4vmzq0b4s9mzqnn4-gnutar-1.32/bin/tar --exclude=precomplete --exclude=.mkdir.done -chf - .) | \
  (cd /nix/store/1impbf3xfc823qnp7bwx09j0fda939b4-thunderbird-78.5.0/lib/thunderbird && tar -xf -)
../../../config/nsinstall -D /nix/store/1impbf3xfc823qnp7bwx09j0fda939b4-thunderbird-78.5.0/bin
rm -f -f /nix/store/1impbf3xfc823qnp7bwx09j0fda939b4-thunderbird-78.5.0/bin/thunderbird
ln -s /nix/store/1impbf3xfc823qnp7bwx09j0fda939b4-thunderbird-78.5.0/lib/thunderbird/thunderbird /nix/store/1impbf3xfc823qnp7bwx09j0fda939b4-thunderbird-78.5.0/bin
make[1]: Leaving directory '/build/thunderbird-78.5.0/obj-x86_64-pc-linux-gnu/comm/mail/installer'
Running desktop-file validation
/nix/store/rh9q5l9wf68v4vqnaag13a2ijas25g14-stdenv-linux/setup: line 97: desktop-file-validate: command not found
```
