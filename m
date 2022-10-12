From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: webkitgtk: avoid special character in derivation name (equal sign)
Date: Wed, 12 Oct 2022 23:59:59 +0000
Message-ID: <195739.c1276857957@nixpkgs.nixlore.dev>
In-Reply-To: <195739@nixpkgs.nixlore.dev>
References: <195739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195739#issuecomment-1276857957
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

no real issue ... mostly cosmetic

could be an issue in 1% edge cases, where strings are delimited by `=`

also `ls` will quote such file paths

> ```$ ls -l```
> ```lrwxrwxrwx  1 user users      101 Okt 13 00:34 libwebkit2gtk-4.0.so -> '/nix/store/99a9lmdlvw0nqxnw44i1818gr1rd53mx-webkitgtk-2.38.0+abi=4.0/lib/libwebkit2gtk-4.0.so.37.57.3'```
