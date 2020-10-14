From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam: add support for pam_gnupg
Date: Wed, 14 Oct 2020 13:53:08 +0000
Message-ID: <97726.c708418657@nixpkgs.nixlore.dev>
In-Reply-To: <97726@nixpkgs.nixlore.dev>
References: <97726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97726#issuecomment-708418657
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I chose the subkey because when I `gpg --decrypt`:
```
┌────────────────────────────────────────────────────────────────┐
│ Please enter the passphrase to unlock the OpenPGP secret key:  │
│ "Doron Behar (Password encryptions) <me@doronbehar.com>"       │
│ 3072-bit ELG key, ID 16EB537E47DAEB9D,                         │
│ created 2019-02-09 (main key ID BB1D362238FABF47).             │
│                                                                │
│                                                                │
│ Passphrase: __________________________________________________ │
│                                                                │
│         <OK>                                    <Cancel>       │
└────────────────────────────────────────────────────────────────┘
```
