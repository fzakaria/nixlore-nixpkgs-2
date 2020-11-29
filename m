From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] copyDesktopItems: add new setup-hook
Date: Sun, 29 Nov 2020 18:01:36 +0000
Message-ID: <105151.c735432312@nixpkgs.nixlore.dev>
In-Reply-To: <105151@nixpkgs.nixlore.dev>
References: <105151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105151#issuecomment-735432312
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@B4dM4n OK I guess there are less duplicated than I thought.

OK first a question. When would one use `makeDesktopItem` without `copyDesktopItems`? I can't think of any real use-case.

I suppose `makeDesktopItem` could just put the result in `$out` not `$out/share/applications` to hint that it's up to `copyDesktopItems` to install them in the right place.
