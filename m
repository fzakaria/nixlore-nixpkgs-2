From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: Allow to (un)define _FORTIFY_SOURCE to make ASan works.
Date: Wed, 30 Nov 2022 07:58:16 +0000
Message-ID: <191192.c1331769116@nixpkgs.nixlore.dev>
In-Reply-To: <191192@nixpkgs.nixlore.dev>
References: <191192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191192#issuecomment-1331769116
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I understand your PR disables fortify (and `-O2`, which sounds odd) on condition of `*_FORTIFY_SOURCE*) dontFortify=1 ;;`. Can you elaborate how it's automatic if you still need to pass `_FORTIFY_SOURCE` define override with `-fsanitize=` anyway?
