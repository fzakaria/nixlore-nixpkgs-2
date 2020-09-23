From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser-bundle-bin: 9.5.4 -> 10.0
Date: Wed, 23 Sep 2020 13:58:44 +0000
Message-ID: <98564.r494690877@nixpkgs.nixlore.dev>
In-Reply-To: <98564@nixpkgs.nixlore.dev>
References: <98564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98564#pullrequestreview-494690877
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Tested OK on `x86_64-linux`

Verified signatures OK:
```
$ gpg --verify tor-browser-linux64-10.0_en-US.tar.xz.asc 
gpg: assuming signed data in 'tor-browser-linux64-10.0_en-US.tar.xz'
gpg: Signature made Tue 22 Sep 2020 09:14:53 AM CEST
gpg:                using RSA key EB774491D9FF06E2
gpg: Good signature from "Tor Browser Developers (signing key) <torbrowser@torproject.org>" [unknown]
gpg: torbrowser@torproject.org: Verified 1 signatures in the past 0 seconds.
     Encrypted 0 messages.
gpg: WARNING: This key is not certified with a trusted signature!
gpg:          There is no indication that the signature belongs to the owner.
Primary key fingerprint: EF6E 286D DA85 EA2A 4BA7  DE68 4E2C 6E87 9329 8290
     Subkey fingerprint: 1107 75B5 D101 FB36 BC6C  911B EB77 4491 D9FF 06E2
$ gpg --verify tor-browser-linux32-10.0_en-US.tar.xz.asc
gpg: assuming signed data in 'tor-browser-linux32-10.0_en-US.tar.xz'
gpg: Signature made Tue 22 Sep 2020 08:52:55 AM CEST
gpg:                using RSA key EB774491D9FF06E2
gpg: Good signature from "Tor Browser Developers (signing key) <torbrowser@torproject.org>" [unknown]
gpg: torbrowser@torproject.org: Verified 2 signatures in the past 6 seconds.
     Encrypted 0 messages.
gpg: WARNING: This key is not certified with a trusted signature!
gpg:          There is no indication that the signature belongs to the owner.
Primary key fingerprint: EF6E 286D DA85 EA2A 4BA7  DE68 4E2C 6E87 9329 8290
     Subkey fingerprint: 1107 75B5 D101 FB36 BC6C  911B EB77 4491 D9FF 06E2
$ sha256sum tor-browser-linux32-10.0_en-US.tar.xz tor-browser-linux64-10.0_en-US.tar.xz
82b204864265e01de993929a4059cbc2f934fbbc4dbe50b3fdd5acc904e00075  tor-browser-linux32-10.0_en-US.tar.xz
54d0e3165b55eee2d3feee94e9f7104797ad78d0f73713a286065ae7ec7459d0  tor-browser-linux64-10.0_en-US.tar.xz
$ nix-hash --type sha256 --to-base32 82b204864265e01de993929a4059cbc2f934fbbc4dbe50b3fdd5acc904e00075
0x80w02ckb6mznrm1gjdpkxk9yf2rdcl16ljjglivq358a309cl2
$ nix-hash --type sha256 --to-base32 54d0e3165b55eee2d3feee94e9f7104797ad78d0f73713a286065ae7ec7459d0
1l2rfknffnh6hsi16dzps1wav5s723vyk57fzv9y5vjmbcbf7l2l
```

Reviewed-by: stigtsp <stigtsp@users.noreply.github.com>
