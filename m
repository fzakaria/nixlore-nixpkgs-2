From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wezterm: unstable-2020-11-22 -> 20210407-nightly
Date: Wed, 07 Apr 2021 08:08:17 +0000
Message-ID: <118712.c814701343@nixpkgs.nixlore.dev>
In-Reply-To: <118712@nixpkgs.nixlore.dev>
References: <118712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118712#issuecomment-814701343
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Try setting `cargoBuildFlags = [ "--features resolver" ];`. If it can't find that feature we need rust 1.51 which is the case since [wez/wezterm@dbd7fc2](https://github.com/wez/wezterm/commit/dbd7fc28a5350b6f7a9f3a8d1d5571197df3ab80).

Added the flags, but it doesn't seem to make any difference. How would I use rust 1.51?
