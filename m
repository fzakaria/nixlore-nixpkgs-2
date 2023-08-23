From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libavif: disable thumbnailer if !build.canExecute host
Date: Wed, 23 Aug 2023 05:12:07 +0000
Message-ID: <250900.c1689291719@nixpkgs.nixlore.dev>
In-Reply-To: <250900@nixpkgs.nixlore.dev>
References: <250900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250900#issuecomment-1689291719
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is `!canExecute` correct? Building the thumbnailer is controlled by `meson.is_cross_build()`. Also, I already submitted nearly the same PR, except I didn't use `canExecute` and avoid a mass-rebuild by keeping the blank line: https://github.com/NixOS/nixpkgs/pull/250813
