From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] time-ghc-modules: init at 1.0.0
Date: Thu, 07 Oct 2021 09:38:30 +0000
Message-ID: <140847.c937624257@nixpkgs.nixlore.dev>
In-Reply-To: <140847@nixpkgs.nixlore.dev>
References: <140847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140847#issuecomment-937624257
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking into ! 
It seems to install too much stuff in bin/
```
ls results/time-ghc-modules/bin/
dist/                      scripts/                   time-ghc-modules           .time-ghc-modules-wrapped 
```

and this is more related to how the program work but just running
```
$ results/time-ghc-modules/bin/time-ghc-modules 
Working dir: /run/user/1000/tmp.aeegivOoQX
cat: timings.tsv: No such file or directory
```
is not very informative
