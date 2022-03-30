From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GraalVM builds broken for x86_64-darwin on unstable
Date: Wed, 30 Mar 2022 07:30:25 +0000
Message-ID: <165670.c1082727624@nixpkgs.nixlore.dev>
In-Reply-To: <165670@nixpkgs.nixlore.dev>
References: <165670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165670#issuecomment-1082727624
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Finished generating 'bb' in 5m 22s.
installing
post-installation fixup
strip is /nix/store/2dwp1nhk1zsv8fq9djqq4nmhih2abnj9-cctools-binutils-darwin-949.0.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/gvy48ay4d4rvmg4ww6933zqsd405k1gc-babashka-0.7.8/bin
patching script interpreter paths in /nix/store/gvy48ay4d4rvmg4ww6933zqsd405k1gc-babashka-0.7.8
/nix/store/gvy48ay4d4rvmg4ww6933zqsd405k1gc-babashka-0.7.8

~/Projects/nixpkgs staging 12h 40m 40s
❯ ./result/bin/bb -e '(+ 1 1)'
2
```

So it seems to be working fine in `staging`.
