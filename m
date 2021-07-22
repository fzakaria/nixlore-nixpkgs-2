From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tdesktop: fix calls and voice chat and clean up tg_owt
Date: Thu, 22 Jul 2021 20:59:42 +0000
Message-ID: <130827.c885229171@nixpkgs.nixlore.dev>
In-Reply-To: <130827@nixpkgs.nixlore.dev>
References: <130827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130827#issuecomment-885229171
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently the option is `ON` and it can use system font I set in `configuration.nix`. If we turn off the option, does it mean it will no longer use system fonts, and instead always use embedded fonts? That may not be acceptable since I need also Japanese and Chinese fonts.

The option is never supposed to provide ability to use system fonts. If you use it, you must provide open sans with tdesktop in some way. If you can't provide it, let it use embedded copy of open sans. Or the UI will be broken.

This has nothing to do with Japanese or Chinese, though.
