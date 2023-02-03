From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bcachefs patches no longer apply on linuxPackages_latest (6.1.6+)
Date: Fri, 03 Feb 2023 08:43:35 +0000
Message-ID: <212086.c1415366908@nixpkgs.nixlore.dev>
In-Reply-To: <212086@nixpkgs.nixlore.dev>
References: <212086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212086#issuecomment-1415366908
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hyperfekt i mean "you" as in "the person who uses it".

We see we can't have both: working bcachefs and it using the latest upstream linux version. So we have to prioritize one.

And i argue to focus on a working bcachefs package even when it does not get the latest linux patches. That should be fine, since it's marked as _testing_.
