From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error when setting console keymap to fr-bepo
Date: Sat, 23 Jul 2022 20:31:38 +0000
Message-ID: <182631.c1193184770@nixpkgs.nixlore.dev>
In-Reply-To: <182631@nixpkgs.nixlore.dev>
References: <182631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182631#issuecomment-1193184770
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce it on 22.05.1928.e3583ad6e53.

A minimal snippet to reproduce looks like the following piece of code. It happens when you use i18n.defaultLocale with the keyMap "fr-bepo". I tried different defaultLocale without better results.

```
  i18n.defaultLocale = "en_US.utf8";
  console.keyMap = "fr-bepo";
```
