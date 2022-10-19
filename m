From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 6.1.36 -> 6.1.40
Date: Wed, 19 Oct 2022 09:11:55 +0000
Message-ID: <196570.c1283682724@nixpkgs.nixlore.dev>
In-Reply-To: <196570@nixpkgs.nixlore.dev>
References: <196570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196570#issuecomment-1283682724
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could it be it requires more hashes to fix?

```
error: hash mismatch in fixed-output derivation '/nix/store/9wpb73xiav7yzbrvalr0jlsipkl9f62n-Oracle_VM_VirtualBox_Extension_Pack-6.1.40.vbox-extpack.drv':
         specified: sha256-PITwF3pHoZaa/3yY4B3c7t1QNI9WzFLWP0wt04rSynU=
            got:    sha256-Kc+EEOJRTqQ5P2P16VW4MReHhzZ5/COumol/tw7z+Eo=
error: hash mismatch in fixed-output derivation '/nix/store/229dajd43ny4270ssqxfj3862gvvqh2i-VBoxGuestAdditions_6.1.40.iso.drv':
         specified: sha256-yYfNyMCMV59W2SHIUmmu6sP69ja6vQHZRhzleck2LN0=
            got:    sha256-1FbFWZJvGo/dclkFbgpQ8SM5/UlBIs8w23c24gMpcMY=
```
