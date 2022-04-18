From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.11] evolution: disable hardware accelerated HTML rendering
Date: Mon, 18 Apr 2022 08:33:49 +0000
Message-ID: <169170.c1101219084@nixpkgs.nixlore.dev>
In-Reply-To: <169170@nixpkgs.nixlore.dev>
References: <169170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169170#issuecomment-1101219084
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You don't need to make a wrapper around another wrapper. The `wrapGAppsHook` can be appended to.

Thanks. Much better! I was wondering whether there was a way to prevent wrapping the binary multiple times.
