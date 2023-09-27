From: "equirosa" <equirosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.05] signal-desktop-beta: 6.30.0-beta.2 -> 6.31.0-beta.1, signal-desktop-beta: 6.31.0-beta.1 -> 6.32.0-beta.1
Date: Wed, 27 Sep 2023 00:58:58 +0000
Message-ID: <257169.c1736504389@nixpkgs.nixlore.dev>
In-Reply-To: <257169@nixpkgs.nixlore.dev>
References: <257169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257169#issuecomment-1736504389
X-GitHub-Login: equirosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for backporting! Quick question: is it ok to also backport `6.31.0` for `signal-desktop`? Ideally we'd keep them in sync, but if `6.31.0` has the same vulnerability that `6.31.0-beta1` did then it makes sense to avoid it
