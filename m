From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdesktop.tg_owt: additional fix for GCC 12 + musl
Date: Sun, 19 Feb 2023 10:31:48 +0000
Message-ID: <217048.c1435951148@nixpkgs.nixlore.dev>
In-Reply-To: <217048@nixpkgs.nixlore.dev>
References: <217048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217048#issuecomment-1435951148
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Together with #217073 cherry-picked on staging-next it builds

```
3e6ba8d316e (HEAD) tdesktop.tg_owt: additional fix for GCC 12 + musl
f919894b06c ell: disable tests on musl
c9849777e3f (nixos/staging-next) Merge #217024: ruby_3_0: fix build on darwin

$ nix build -f . pkgsMusl.tdesktop.tg_owt

$
```
