From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGraalvmNativeImage: allow LC_ALL overrides
Date: Sun, 03 Jul 2022 17:18:54 +0000
Message-ID: <180027.c1173139259@nixpkgs.nixlore.dev>
In-Reply-To: <180027@nixpkgs.nixlore.dev>
References: <180027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180027#issuecomment-1173139259
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with `babashka`:

```
$ ./result/bin/bb -e '(prn "bépo àê")'
"bépo àê"
```
