From: "tg-x" <tg-x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nyxt: 2020-10-23 -> 2021-03-27
Date: Thu, 01 Apr 2021 21:37:09 +0000
Message-ID: <117902.c812186038@nixpkgs.nixlore.dev>
In-Reply-To: <117902@nixpkgs.nixlore.dev>
References: <117902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117902#issuecomment-812186038
X-GitHub-Login: tg-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nice to see an effort of getting nyxt build on nix!

just tried this build via `nix run 'nixpkgs#nyxt'` from the latest nixpkgs master

first two issues i found:
- no TLS support available (TLS/SSL support not available; install glib-networking)
- fonts are too small when using Wayland, and `zoom-in-page` doesnt increase them, only the rest of the page (with Xwayland fonts are OK)
