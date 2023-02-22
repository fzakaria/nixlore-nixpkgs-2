From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongosh 1.6.2 -> 1.8.0
Date: Wed, 22 Feb 2023 01:03:36 +0000
Message-ID: <217459.c1439292356@nixpkgs.nixlore.dev>
In-Reply-To: <217459@nixpkgs.nixlore.dev>
References: <217459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217459#issuecomment-1439292356
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build is failing on linux:
```
npm ERR! In file included from ../src/mongocrypt.cc:1:
npm ERR! ../src/mongocrypt.h:15:10: fatal error: mongocrypt/mongocrypt.h: No such file or directory
npm ERR!    15 | #include <mongocrypt/mongocrypt.h>
npm ERR!       |          ^~~~~~~~~~~~~~~~~~~~~~~~~
```
