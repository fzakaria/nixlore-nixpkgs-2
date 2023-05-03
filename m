From: "SharzyL" <SharzyL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wpsoffice: no steam-run
Date: Wed, 03 May 2023 05:51:40 +0000
Message-ID: <229588.c1532480975@nixpkgs.nixlore.dev>
In-Reply-To: <229588@nixpkgs.nixlore.dev>
References: <229588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229588#issuecomment-1532480975
X-GitHub-Login: SharzyL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The crash was caused by the missing `libudev.so` in `libcef.so`, now solved in ef8d71482ed09b4868fd7482feacdc355033910f
