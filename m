From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacs: {28,29.1-rc1} -> 29.1
Date: Mon, 31 Jul 2023 02:41:49 +0000
Message-ID: <246203.c1657411963@nixpkgs.nixlore.dev>
In-Reply-To: <246203@nixpkgs.nixlore.dev>
References: <246203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246203#issuecomment-1657411963
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How to fix the miscompilations on Darwin?

Afaik this only happens on aarch64-darwin?
I think we should disable native compilation for aarch64-darwin for the time being.

This should "only" result in a performance regression for users, not a functional regression.
