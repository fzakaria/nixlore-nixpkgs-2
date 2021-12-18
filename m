From: "srid" <srid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Idris2: compiled executables are broken on Mac
Date: Sat, 18 Dec 2021 17:58:28 +0000
Message-ID: <151223.c997239016@nixpkgs.nixlore.dev>
In-Reply-To: <151223@nixpkgs.nixlore.dev>
References: <151223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151223#issuecomment-997239016
X-GitHub-Login: srid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/code/idris-template]$ DYLD_LIBRARY_PATH=/nix/store/3c286s013wsbb6f5mx3vpskfag8w6ql7-idris2-0.5.1/lib ./build/exec/hello_app/hello.so
Hello world!

[nix-shell:~/code/idris-template]$
```
