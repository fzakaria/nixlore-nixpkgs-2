From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.inotify: disable on darwin
Date: Fri, 07 Jul 2023 07:52:51 +0000
Message-ID: <242015.c1624941748@nixpkgs.nixlore.dev>
In-Reply-To: <242015@nixpkgs.nixlore.dev>
References: <242015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242015#issuecomment-1624941748
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's already marked in there as `broken` for `darwin`: https://github.com/NixOS/nixpkgs/blob/php/inotify-extension-is-only-available-on-linux/pkgs/development/php-packages/inotify/default.nix#L0-L1

I have the feeling that we should keep this PR in order to avoid `broken` extensions.
