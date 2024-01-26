From: "overby-me" <overby-me@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pkgsStatic.cachix` fails to build
Date: Fri, 26 Jan 2024 10:00:22 +0000
Message-ID: <188401.c1911780310@nixpkgs.nixlore.dev>
In-Reply-To: <188401@nixpkgs.nixlore.dev>
References: <188401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188401#issuecomment-1911780310
X-GitHub-Login: overby-me
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar 
Seems to be broken again on master:
```
       > Using Parsec parser
       > pkg-config: readCreateProcess: posix_spawnp: does not exist (No such file or directory)
       For full logs, run 'nix log /nix/store/4k1hngfv4kabq9j04xnnfppl8yq1hzjf-hercules-ci-cnix-store-static-x86_64-unknown-linux-musl-0.3.4.0.drv'.
```
