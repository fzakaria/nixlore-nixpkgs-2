From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: security.pki.caCertificateBlacklist is broken
Date: Tue, 01 Dec 2020 09:41:18 +0000
Message-ID: <93230.c736356258@nixpkgs.nixlore.dev>
In-Reply-To: <93230@nixpkgs.nixlore.dev>
References: <93230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93230#issuecomment-736356258
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MRTC:

```
nix-build -E '((import ./. {}).cacert.override { blacklist = [ "CFCA EV ROOT" ]; })
```
