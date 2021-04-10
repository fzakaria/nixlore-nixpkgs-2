From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium fails to build on nixpkgs master
Date: Sat, 10 Apr 2021 10:15:01 +0000
Message-ID: <118931.c817112595@nixpkgs.nixlore.dev>
In-Reply-To: <118931@nixpkgs.nixlore.dev>
References: <118931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118931#issuecomment-817112595
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think using the patch from archlinux, or using a downgraded version only defined in the chromium derivation for now, and dropping this once M90 is released both work.

We shouldn't keep chromium broken for people building master.
