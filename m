From: "mikroskeem" <mikroskeem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnupg 2.3.x update broke smartcard (Yubikey) support on Darwin
Date: Sun, 13 Feb 2022 14:51:04 +0000
Message-ID: <155629.c1038170932@nixpkgs.nixlore.dev>
In-Reply-To: <155629@nixpkgs.nixlore.dev>
References: <155629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155629#issuecomment-1038170932
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI issue was actually not about that error message (and its fix #155651). However, [`disable-ccid`](https://github.com/NixOS/nixpkgs/issues/155629#issuecomment-1016622930) provided a fix for described smartcard support.

I am still unsure why builtin CCID driver fails to handle smartcards now. This issue should stay open for further investigation.
