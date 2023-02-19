From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdesktop.tg_owt: additional fix for GCC 12 + musl
Date: Sun, 19 Feb 2023 12:43:44 +0000
Message-ID: <217048.c1435979194@nixpkgs.nixlore.dev>
In-Reply-To: <217048@nixpkgs.nixlore.dev>
References: <217048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217048#issuecomment-1435979194
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rebased with the `ell` PR, now it builds (reliably):

```
$ nix build github:yu-re-ka/nixpkgs/musl-tg-owt#tdesktop.tg_owt 

$
