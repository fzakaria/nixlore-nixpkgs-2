From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running unstable apps on 20.03 can corrupt the font cache
Date: Tue, 08 Sep 2020 04:21:21 +0000
Message-ID: <97418.c688609195@nixpkgs.nixlore.dev>
In-Reply-To: <97418@nixpkgs.nixlore.dev>
References: <97418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97418#issuecomment-688609195
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No problems with the previous unstable update, the one that lived for about two weeks:

```
nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/c59ea8b8a0e7f927e7291c14ea6cd1bd3a16ff38.tar.gz -p pango --run 'pango-view /etc/issue'
```

Starts having issues with:

``` 
nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/a31736120c5de6e632f5a0ba1ed34e53fc1c1b00.tar.gz -p pango --run 'pango-view /etc/issue'
```
