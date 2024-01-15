From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/stdenv/linux: Add powerpc64 bootstrap-files
Date: Mon, 15 Jan 2024 13:22:36 +0000
Message-ID: <255451.c1892169256@nixpkgs.nixlore.dev>
In-Reply-To: <255451@nixpkgs.nixlore.dev>
References: <255451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255451#issuecomment-1892169256
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
checking for references to /build/ in /nix/store/fnl8ksa55r53nr6rp6hnlf1xwkvzn15x-hello-2.12.1...
gzipping man pages under /nix/store/fnl8ksa55r53nr6rp6hnlf1xwkvzn15x-hello-2.12.1/share/man/
patching script interpreter paths in /nix/store/fnl8ksa55r53nr6rp6hnlf1xwkvzn15x-hello-2.12.1
stripping (with command strip and flags -S -p) in  /nix/store/fnl8ksa55r53nr6rp6hnlf1xwkvzn15x-hello-2.12.1/bin
/nix/store/fnl8ksa55r53nr6rp6hnlf1xwkvzn15x-hello-2.12.1
puna@HC ~/d/nixpkgs (bootstrap/powerpc64-linux_v2)> /nix/store/fnl8ksa55r53nr6rp6hnlf1xwkvzn15x-hello-2.12.1/bin/hello 
Hello, world!
```

Files seem to work fine, ready for review (with the caveat of the files still having to be put onto tarballs.nixos.org & fetched from there of course).
