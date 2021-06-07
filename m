From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-bin: Avoid including both the wrapped and unwrapped versions.
Date: Mon, 07 Jun 2021 16:06:48 +0000
Message-ID: <125669.c856068569@nixpkgs.nixlore.dev>
In-Reply-To: <125669@nixpkgs.nixlore.dev>
References: <125669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125669#issuecomment-856068569
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Basically a revert of [00dc25b](https://github.com/NixOS/nixpkgs/commit/00dc25ba430a0392d689a1a0ed3fff06e124c3cf). I don't mind.

Yes, except that now there is a command which does the correct thing above and that this patch (commit 00dc25b) is no longer necessary.
