From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hello: 2.10 -> 2.12
Date: Mon, 24 Jan 2022 19:47:46 +0000
Message-ID: <156591.c1020479928@nixpkgs.nixlore.dev>
In-Reply-To: <156591@nixpkgs.nixlore.dev>
References: <156591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156591#issuecomment-1020479928
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgsMusl.hello` regressed on tests:
```
hello> FAIL: tests/multibyte-1
hello> =======================
hello> 1c1
hello> < hello: conversion to a multibyte string failed: Invalid or incomplete multibyte or wide character
hello> ---
hello> > hello 世界
hello> FAIL tests/multibyte-1 (exit status: 1)
```
Switching to draft.
