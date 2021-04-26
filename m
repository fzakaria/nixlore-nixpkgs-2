From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnupg-ccid.rules - rules for CCID permission configuration
Date: Mon, 26 Apr 2021 06:31:51 +0000
Message-ID: <120694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120694
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
I'm testing out some stuff with gnupg-2.3.1. It looks like they default to CCID over PC/SC mode, and this made me notice that we don't have a nixos module for enabling gnupg's udev rules for this scenario.

I don't know the exact canonical source for the rules. Their online doc pages link to it and say to download it and place it manually. I think I'll go ahead and create a module/package for it.

https://gnupg.org/howtos/card-howto/en/smartcard-howto-single.html
https://gnupg.org/howtos/card-howto/en/gnupg-ccid.rules
https://gnupg.org/howtos/card-howto/en/gnupg-ccid

---
GitHub: https://github.com/NixOS/nixpkgs/issues/120694
