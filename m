From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perl530Packages.PerconaToolkit doesn't exec (Exec format error)
Date: Wed, 01 Jul 2020 06:47:04 +0000
Message-ID: <91419.c652226723@nixpkgs.nixlore.dev>
In-Reply-To: <91419@nixpkgs.nixlore.dev>
References: <91419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91419#issuecomment-652226723
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is also broken on linux for similar reasons

Testing on master at 7887081737bbffc96c3a810a271fce252c356168
```
$ nix run -f . perl530Packages.PerconaToolkit -c pt-kill
/nix/store/66hc282zl28zfr8727i681vz23bqwp16-coreutils-8.31/bin/env: ‘perl -I/nix/store/kfrlhcjp3hp7vs83y701xzd542k8sm7k-perl-5.30.3/lib/perl5/site_perl -I/nix/store/5mjxg7f5lmfxrcvc02bf6lvagkrchbqd-perl5.30.3-DBD-mysql-4.050/lib/perl5/site_perl -I/nix/sto’: No such file or directory
/nix/store/66hc282zl28zfr8727i681vz23bqwp16-coreutils-8.31/bin/env: use -[v]S to pass options in shebang lines
```
