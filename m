From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghdl-llvm is missing zlib at runtime
Date: Fri, 15 Sep 2023 07:01:54 +0000
Message-ID: <113401.c1720777871@nixpkgs.nixlore.dev>
In-Reply-To: <113401@nixpkgs.nixlore.dev>
References: <113401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113401#issuecomment-1720777871
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works in NixOS 23.05:

```
$ nix-shell -p ghdl-llvm
$ ghdl -a hello.vhdl 
$ ghdl -e hello_world
$ ghdl -r hello_world
Hello world!
```

With hello.vhdl from https://gritbub-ghdl.readthedocs.io/en/latest/using/QuickStartGuide.html.
