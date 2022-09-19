From: "robx" <robx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.openssl_3_0 fails to build
Date: Mon, 19 Sep 2022 15:50:44 +0000
Message-ID: <160756.c1251208905@nixpkgs.nixlore.dev>
In-Reply-To: <160756@nixpkgs.nixlore.dev>
References: <160756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160756#issuecomment-1251208905
X-GitHub-Login: robx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to have been fixed in the meantime.

```
$ nix build nixpkgs#openssl_3_0
$ ldd result-bin/bin/openssl
	not a dynamic executable
```
