From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taglib: 0.13.0 -> 0.13.1
Date: Fri, 28 Jul 2023 19:00:17 +0000
Message-ID: <245926.c1656189986@nixpkgs.nixlore.dev>
In-Reply-To: <245926@nixpkgs.nixlore.dev>
References: <245926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245926#issuecomment-1656189986
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needs a `.pc` fix:

```
       > It is very likely that paths are being joined improperly.
       > ex: "${prefix}/@CMAKE_INSTALL_LIBDIR@" should be "@CMAKE_INSTALL_FULL_LIBDIR@"
       > Please see https://github.com/NixOS/nixpkgs/issues/144170 for more details.
```
