From: "fiksn" <fiksn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-containerregistry: 0.6.0 -> 0.8.0
Date: Tue, 12 Apr 2022 09:34:31 +0000
Message-ID: <166583.c1096449140@nixpkgs.nixlore.dev>
In-Reply-To: <166583@nixpkgs.nixlore.dev>
References: <166583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166583#issuecomment-1096449140
X-GitHub-Login: fiksn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ping @davidmohar @fiksn to test on Darwin 🙏

I did `nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/2366f0554e32e4424e45a4bdbd12515b2db13ead.tar.gz -p go-containerregistry --run "crane version"` on Darwin:

```
[...]
installing
post-installation fixup
strip is /nix/store/5ck4cqng1sikzqzikqrr4blfwy6z7sby-Toolchains/XcodeDefault.xctoolchain/bin/strip
stripping (with command strip and flags -S) in /nix/store/djv28gzqc452kldfk2il7pddv2m8z1wj-go-containerregistry-0.8.0/bin
patching script interpreter paths in /nix/store/djv28gzqc452kldfk2il7pddv2m8z1wj-go-containerregistry-0.8.0
strip is /nix/store/5ck4cqng1sikzqzikqrr4blfwy6z7sby-Toolchains/XcodeDefault.xctoolchain/bin/strip
stripping (with command strip and flags -S) in /nix/store/w3yyipa5b3lh5rvihq8vj79mxjhrha75-go-containerregistry-0.8.0-crane/bin
patching script interpreter paths in /nix/store/w3yyipa5b3lh5rvihq8vj79mxjhrha75-go-containerregistry-0.8.0-crane
strip is /nix/store/5ck4cqng1sikzqzikqrr4blfwy6z7sby-Toolchains/XcodeDefault.xctoolchain/bin/strip
stripping (with command strip and flags -S) in /nix/store/y7i2hkn8a5w8rcam09283wappk4slgcs-go-containerregistry-0.8.0-gcrane/bin
patching script interpreter paths in /nix/store/y7i2hkn8a5w8rcam09283wappk4slgcs-go-containerregistry-0.8.0-gcrane
[...]
v0.8.0
```
thus ✅
