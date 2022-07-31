From: "gravndal" <gravndal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: selector 'glibc-locales' matches no derivations
Date: Sun, 31 Jul 2022 15:39:57 +0000
Message-ID: <183960.c1200448498@nixpkgs.nixlore.dev>
In-Reply-To: <183960@nixpkgs.nixlore.dev>
References: <183960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183960#issuecomment-1200448498
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Notice I overlooked this yesterday.

> I should clarify this was broken before I started changing the locale settings - otherwise I would not have touched them. There is no working generation to fall back to, AFAIK this was broken on my fresh install.

If this really was always broken your best bet might be to boot an up to date install medium and run `nixos-install` again, as your configuration.nix seems fine aside from the—as we've already covered—broken locale settings.

Unless someone with deeper knowledge ends up sweeping in and saving the day that is.
