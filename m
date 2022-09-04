From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/i18n: add option for character set
Date: Sun, 04 Sep 2022 11:34:50 +0000
Message-ID: <189075.c1236317586@nixpkgs.nixlore.dev>
In-Reply-To: <189075@nixpkgs.nixlore.dev>
References: <189075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189075#issuecomment-1236317586
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's very unintuitive that people should have to manually set a character set.

Indeed.
> Why can't we just add the locale program to initrd?

How much would that increase the size of `initrd` and is that amount acceptable? AFAIK there will be an `initrd` copy for every system generation in `/boot` and some people might have a `/boot` on a separate small-ish partition.
