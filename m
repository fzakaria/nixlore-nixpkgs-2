From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyqt6: init
Date: Thu, 02 Jun 2022 01:57:56 +0000
Message-ID: <175510.c1144336261@nixpkgs.nixlore.dev>
In-Reply-To: <175510@nixpkgs.nixlore.dev>
References: <175510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175510#issuecomment-1144336261
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Qt-6 does not support installing everything into different prefixes, or multi output derivations as we call them. Even with the configure script (a cmake wrapper actually), this restriction still cannot be lifted, if I understood correctly.
```
qtbase> Fine tuning of installation directory layout. Note that all directories
qtbase> except -sysconfdir should be located under -prefix:
```
(excerpted from `./configure --help`)
