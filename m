From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vaultenv: reduce closure size
Date: Tue, 26 Oct 2021 19:31:12 +0000
Message-ID: <142945.c952247193@nixpkgs.nixlore.dev>
In-Reply-To: <142945@nixpkgs.nixlore.dev>
References: <142945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142945#issuecomment-952247193
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds for me.
All deps are probably used elsewhere in your deployment, so the overhead of vaultenv itself is likely just 5.8 MB in practice.

```
     57048 /nix/store/2z8hacx9dphisbf7syd9hvkiw4578r23-libffi-3.4.2
    124336 /nix/store/c5giadpm71mvla6202mhz32x9criabna-zlib-1.2.11
    260816 /nix/store/1mpxs3109cjrbhmi3q1vmvc0djz102pl-libidn2-2.3.2
    751904 /nix/store/cwpvavf3z4dyrxmgm8jayadfr1ra8fkp-gmp-6.2.1
   1634416 /nix/store/11xpmmwy95396nkhih3qc3814lqhqb8f-libunistring-0.9.10
   5763472 /nix/store/zyfcwg4gwby6ryxbx69pbj6hnfrxhxzx-vaultenv-0.13.3
   5995320 /nix/store/7fv9v6mnlkb4ddf9kz1snknbvbfbcbx0-gcc-10.3.0-lib
  31244424 /nix/store/mij848h2x5wiqkwhg027byvmf9x3gx7y-glibc-2.33-50
  45831736 total
```
