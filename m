From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub: Fix incorrect upgrade to new `jsonStateLine`
Date: Mon, 06 Jul 2020 22:52:29 +0000
Message-ID: <92520.c654503077@nixpkgs.nixlore.dev>
In-Reply-To: <92520@nixpkgs.nixlore.dev>
References: <92520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92520#issuecomment-654503077
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The empty line is there on every NixOS host with Grub I have ;)
I can confirm it fixes the issue I had. It did also run grub-install, but I guess that doesn't hurt.
