From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blackbox 2.0.0 fails to build
Date: Tue, 07 Sep 2021 20:42:42 +0000
Message-ID: <134445.c914616629@nixpkgs.nixlore.dev>
In-Reply-To: <134445@nixpkgs.nixlore.dev>
References: <134445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134445#issuecomment-914616629
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fails on aarch64-linux but for a different reason
```
blackbox> ========== Decrypting new/changed files: START
blackbox> Please enter the passphrase to unlock the OpenPGP secret key:
blackbox> "Bob Example (my password is the lowercase letter b) <bob@example.com>"
blackbox> 3072-bit RSA key, ID 4D88605DA7B4752D,
blackbox> created 2021-09-07 (main key ID 58065DE4EAD1E8E1).
blackbox> Passphrase: b
blackbox> gpg-agent[709]: failed to unprotect the secret key: Timeout
blackbox> gpg-agent[709]: failed to read the secret key
blackbox> gpg-agent[709]: command 'PKDECRYPT' failed: Timeout <Pinentry>
blackbox> gpg: decryption failed: No secret key
blackbox> gpg-agent[701]: socket file has been removed - shutting down
blackbox> gpg-agent[701]: gpg-agent (GnuPG) 2.2.27 stopped
blackbox> gpg-agent[709]: socket file has been removed - shutting down
blackbox> gpg-agent[709]: gpg-agent (GnuPG) 2.2.27 stopped
blackbox> make: *** [Makefile:146: confidence] Error 1
```
