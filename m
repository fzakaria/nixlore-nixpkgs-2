From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circt: fix darwin build
Date: Fri, 10 Feb 2023 10:38:00 +0000
Message-ID: <215041.c1425602786@nixpkgs.nixlore.dev>
In-Reply-To: <215041@nixpkgs.nixlore.dev>
References: <215041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215041#issuecomment-1425602786
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want to avoid adding the variable into build environment, you could
```nix
{ # ...
   LIT_FILTER_OUT = if condition then "string" else null;
```
