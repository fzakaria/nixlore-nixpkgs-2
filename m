From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] asciidoc: 8.6.9 -> 9.0.4
Date: Sat, 21 Nov 2020 20:07:05 +0000
Message-ID: <102398.c731629962@nixpkgs.nixlore.dev>
In-Reply-To: <102398@nixpkgs.nixlore.dev>
References: <102398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102398#issuecomment-731629962
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, this is the error when not setting the catalog files:
```
  python3 a2x.py -f manpage doc/asciidoc.1.txt
  a2x: ERROR: "/nix/store/l75cxsdxrzkq5s4h4si9rql0xgjf0bax-libxml2-2.9.10-bin/bin/xmllint" --nonet --noout --valid "/build/source/doc/asciidoc.1.xml" returned non-zero exit status 4
```
