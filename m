From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg: add patch disallowing compressed signatures and certificates
Date: Thu, 07 Jul 2022 06:08:29 +0000
Message-ID: <180336.c1177128632@nixpkgs.nixlore.dev>
In-Reply-To: <180336@nixpkgs.nixlore.dev>
References: <180336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180336#issuecomment-1177128632
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch broke tests of `gpgme` and thus many builds.

EDIT: the log is a little messy, so let me post the relevant part:
```
t-verify:310: Double plaintext message not detected
FAIL: t-verify
```
