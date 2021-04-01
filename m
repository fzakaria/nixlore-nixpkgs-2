From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nyxt: 2020-10-23 -> 2021-03-27
Date: Thu, 01 Apr 2021 22:50:00 +0000
Message-ID: <117902.c812218014@nixpkgs.nixlore.dev>
In-Reply-To: <117902@nixpkgs.nixlore.dev>
References: <117902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117902#issuecomment-812218014
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>nice to see an effort of getting nyxt build on nix!
>
>just tried this build via `nix run 'nixpkgs#nyxt'` from the latest nixpkgs master

I have no idea how many bugs there are in the choice of «which Nyxt» here…

>first two issues i found:
>- no TLS support available (TLS/SSL support not available; install glib-networking)

Under a fresh user works fine for me. This _does_ happen if I run «lispPackages.nyxt» version instead of top-level «nyxt» version, though

>- fonts are too small and `zoom-in-page` doesnt increase them, only the rest of the page

Maybe the page uses some creative styling that WebKit refuses to scale? Does Midori behave the same?
