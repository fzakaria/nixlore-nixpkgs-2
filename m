From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] esbuild: 0.16.7 -> 0.16.12
Date: Mon, 09 Jan 2023 14:30:05 +0000
Message-ID: <207223.c1375708848@nixpkgs.nixlore.dev>
In-Reply-To: <207223@nixpkgs.nixlore.dev>
References: <207223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207223#issuecomment-1375708848
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke `deltachat-desktop`:
```
error: both `vendorHash` and `vendorSha256` set. only one can be set.
```
@NixOS/ofborg Shouldn't ofborg have caught that?

Fixed in https://github.com/NixOS/nixpkgs/pull/209885
