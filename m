From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/98] staging-next 2023-05-02
Date: Sun, 07 May 2023 09:04:07 +0000
Message-ID: <229429.c1537364239@nixpkgs.nixlore.dev>
In-Reply-To: <229429@nixpkgs.nixlore.dev>
References: <229429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229429#issuecomment-1537364239
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`notmuch`: relevant parts of test logs (thanks to Lily):
```
T350-crypto: Testing PGP/MIME signature verification and decryption
 PASS   emacs delivery of signed message via fcc
 PASS   emacs delivery of signed message via fcc and smtp
 PASS   signed part content-type indexing
 PASS   signature verification
 PASS   detection of modified signed contents
 PASS   corrupted pgp/mime signature
 PASS   signature verification without full user ID validity
 PASS   signature verification with signer key unavailable
FATAL: /build/notmuch-0.37/test/T350-crypto.sh: interrupted by signal 15

[...]
T357-index-decryption: Testing indexing decrypted mail
FATAL: /build/notmuch-0.37/test/T357-index-decryption.sh: interrupted by signal 15
```
