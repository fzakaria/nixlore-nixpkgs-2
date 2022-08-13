From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] meson: 0.61.2 -> 0.63.0
Date: Sat, 13 Aug 2022 20:14:03 +0000
Message-ID: <171069.c1214216215@nixpkgs.nixlore.dev>
In-Reply-To: <171069@nixpkgs.nixlore.dev>
References: <171069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171069#issuecomment-1214216215
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gjs` started failing one test with TIMEOUT on `staging` after e474134ea0b474c29a9644b2fa09b35fabc060fb `meson: 0.62.2 → 0.63.0` as:

```
$ nix build --no-link -f. -L gjs
...
gjs> Summary of Failures:
gjs> 66/69 gjs:Scripts / CommandLine            TIMEOUT        30.04s   killed by signal 15 SIGTERM
gjs> 67/69 gjs:JS / Introspection               TIMEOUT        30.02s   killed by signal 15 SIGTERM
gjs> 68/69 gjs:C / Internal API tests           TIMEOUT        30.01s   killed by signal 15 SIGTERM
gjs> 69/69 gjs:C / API tests                    TIMEOUT        60.01s   killed by signal 15 SIGTERM
```
