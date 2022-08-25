From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gensio: 2.3.7 -> 2.5.5
Date: Thu, 25 Aug 2022 21:57:00 +0000
Message-ID: <170180.c1227800396@nixpkgs.nixlore.dev>
In-Reply-To: <170180@nixpkgs.nixlore.dev>
References: <170180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170180#issuecomment-1227800396
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Emantor is this behavior of a binary in gensio inteded?
```

[nix-shell:~/.cache/nixpkgs-review/pr-170180]$ ./results/gensio/bin/greflector --version
./results/gensio/bin/greflector: line 7: syntax error near unexpected token `('
./results/gensio/bin/greflector: line 7: `def dump_buffer(buf):'
```
