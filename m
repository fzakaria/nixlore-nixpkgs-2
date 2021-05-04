From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdnf: 0.61.1 -> 0.62.0
Date: Tue, 04 May 2021 22:52:03 +0000
Message-ID: <121747.c832298288@nixpkgs.nixlore.dev>
In-Reply-To: <121747@nixpkgs.nixlore.dev>
References: <121747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121747#issuecomment-832298288
X-GitHub-Login: rb2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, wait a second. I manually applied the diff and 

```
[...]
post-installation fixup
strip is /nix/store/pvms38jd72iqdrn3j376yfwcik0wvsiv-cctools-binutils-darwin-949.0.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7a4h0fygvzzlnjamivxy57kg5cdld400-libdnf-0.62.0/lib 
patching script interpreter paths in /nix/store/7a4h0fygvzzlnjamivxy57kg5cdld400-libdnf-0.62.0
/nix/store/7a4h0fygvzzlnjamivxy57kg5cdld400-libdnf-0.62.0
```

Maybe something is wrong with my review environment
