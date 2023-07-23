From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnutar: 1.34 -> 1.35
Date: Sun, 23 Jul 2023 06:27:14 +0000
Message-ID: <244293.c1646758825@nixpkgs.nixlore.dev>
In-Reply-To: <244293@nixpkgs.nixlore.dev>
References: <244293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244293#issuecomment-1646758825
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  "_libintl_setlocale", referenced from:
      _main in tar.o
  "_libintl_textdomain", referenced from:
      _main in tar.o
ld: symbol(s) not found for architecture x86_64
```

Might be easy to workaround with `--disable-nls` (or by adding `gettext` depend). Looking.
