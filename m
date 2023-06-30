From: "SaltyKitkat" <SaltyKitkat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: enable IME support under plasma wayland
Date: Fri, 30 Jun 2023 02:16:15 +0000
Message-ID: <239306.c1614020691@nixpkgs.nixlore.dev>
In-Reply-To: <239306@nixpkgs.nixlore.dev>
References: <239306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239306#issuecomment-1614020691
X-GitHub-Login: SaltyKitkat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I attempted to use this (because I would love to have IME support in several electron apps working), but I still can't seem to use fcitx5-mozc with logseq with this PR (or other electron apps by manually appending the `--enable-wayland-ime` flag)
> 
> Did you have to do anything else special for this to work?

I use plasma wayland, and set virtual keyboard to fcitx5.

It seems that wayland IME protocol support is related with desktop environment, so maybe this may only work on plasma, and we need different workaround on other DEs.
