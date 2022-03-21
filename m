From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnupg 2.3.x update broke smartcard (Yubikey) support on Darwin
Date: Mon, 21 Mar 2022 23:54:36 +0000
Message-ID: <155629.c1074535324@nixpkgs.nixlore.dev>
In-Reply-To: <155629@nixpkgs.nixlore.dev>
References: <155629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155629#issuecomment-1074535324
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're probably missing udev rules or whatever the mac equivalent is. I covered this and provided lots of various working/non-working configurations, with/without "disable-ccid" when I did the gpg23 PR.
