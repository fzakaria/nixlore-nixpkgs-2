From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.binwalk: add dependencies
Date: Fri, 31 Jul 2020 16:36:46 +0000
Message-ID: <94268.c667217928@nixpkgs.nixlore.dev>
In-Reply-To: <94268@nixpkgs.nixlore.dev>
References: <94268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94268#issuecomment-667217928
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a commit to update the expression of `cramfsswap` for the binary to be usable:
```shell
# before
$ nix-shell --pure -p 'cramfsswap' --run 'cramfsswap -h'/nixpkgs
/tmp/nix-shell-10374-0/rc: line 1: cramfsswap: command not found

# after
$ nix-shell --pure -p 'cramfsswap' --run 'cramfsswap -h'
Usage: cramfsswap <in> <out>
```
