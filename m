From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koka: init at 2.1.1
Date: Wed, 24 Mar 2021 12:43:47 +0000
Message-ID: <117447.c805789546@nixpkgs.nixlore.dev>
In-Reply-To: <117447@nixpkgs.nixlore.dev>
References: <117447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117447#issuecomment-805789546
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running in pure Nix shell, found out I needed cmake and gcc in path.

```ShellSession
$ nix-shell --pure -p koka -I nixpkgs=. 
$ koka /tmp/koka/samples/basic/caesar.kk 
compile: /tmp/koka/samples/basic/caesar.kk
loading: std/core
loading: std/core/types
loading: std/core/hnd
loading: std/num/double
loading: std/text/parse
loading: std/num/int32
check  : tmp/koka/samples/basic/caesar
linking: tmp_koka_samples_basic_caesar
created: out/v2.1.1/clang-debug/tmp_koka_samples_basic_caesar
 
plain  : Koka is a well-typed language
encoded: Krnd lv d zhoo-wbshg odqjxdjh
cracked: Koka is a well-typed language
```
