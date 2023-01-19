From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind-light: fix build for FreeBSD
Date: Thu, 19 Jan 2023 21:14:38 +0000
Message-ID: <211627.c1397618596@nixpkgs.nixlore.dev>
In-Reply-To: <211627@nixpkgs.nixlore.dev>
References: <211627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211627#issuecomment-1397618596
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Technically, it would be more correct to use the version from the system triple, but we don't have a convenient helper to get that, and nothing in Nixpkgs is likely to work if there's a mismatch between the packaged FreeBSD version and the FreeBSD kernel version anyway, so this is fine for now.

I'm now using the helper to get that, which as @Ericson2314 kindly pointed out to me on Matrix, does exist after all.
