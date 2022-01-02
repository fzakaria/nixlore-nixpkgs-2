From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.11] qemu: add support for JACK audio
Date: Sun, 02 Jan 2022 12:39:31 +0000
Message-ID: <153188.c1003709577@nixpkgs.nixlore.dev>
In-Reply-To: <153188@nixpkgs.nixlore.dev>
References: <153188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153188#issuecomment-1003709577
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd be nervous introducing this to stable, because it will cause qemu to suddenly break on any obscure platforms that jack has problems with.

It would be fine if it were default disabled though.
