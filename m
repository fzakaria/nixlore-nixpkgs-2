From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grim: patch for 32bit platforms
Date: Sat, 08 Oct 2022 13:44:50 +0000
Message-ID: <195080.c1272323974@nixpkgs.nixlore.dev>
In-Reply-To: <195080@nixpkgs.nixlore.dev>
References: <195080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195080#issuecomment-1272323974
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we should also pass `NIX_CFLAGS_COMPILE = "-Wno-error";` so that future gcc versions won't break the build here. Reason: -Werror is helpful for developers, useless for a 3rd party.

We can actually just use the intended meson flag for this. No clue why upstream defaults to true and doesn't tie this to meson's release/debug build dichotomy.
