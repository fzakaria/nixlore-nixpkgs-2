From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Migrate from glibc's libcrypt to libxcrypt
Date: Thu, 20 Oct 2022 18:52:12 +0000
Message-ID: <181764.c1285996448@nixpkgs.nixlore.dev>
In-Reply-To: <181764@nixpkgs.nixlore.dev>
References: <181764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181764#issuecomment-1285996448
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests can get weird sometimes
```
AssertionError: did not expect 'darwin' platform would have native support for 'bcrypt'
```
https://nix-cache.s3.amazonaws.com/log/1lhcrj4003daw01abrqshwlz3765qdyd-python3.10-passlib-1.7.4.drv
