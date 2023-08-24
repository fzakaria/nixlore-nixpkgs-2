From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libcxxabi on Darwin
Date: Thu, 24 Aug 2023 07:11:40 +0000
Message-ID: <251091.c1691130264@nixpkgs.nixlore.dev>
In-Reply-To: <251091@nixpkgs.nixlore.dev>
References: <251091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251091#issuecomment-1691130264
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently unable to match your reproducer on the nixos-unstable or master branches, because I'm seeing a libcxxabi version 11, not 15 as you have. Please can you share exactly the nix expression you're trying to build with enough bits to reproduce.
```
~/.local/src/nixpkgs $ nix eval --raw --system x86_64-darwin .?rev=$(git rev-parse upstream/nixos-unstable)#libcxxabi
/nix/store/9sgx1ngang7dlq1hdhn30kk9dl4siz6w-libcxxabi-11.1.0
```
