From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: add platforms
Date: Thu, 21 Jul 2022 02:26:30 +0000
Message-ID: <182294.c1190965435@nixpkgs.nixlore.dev>
In-Reply-To: <182294@nixpkgs.nixlore.dev>
References: <182294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182294#issuecomment-1190965435
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe this should go into staging, since it'll cause mass rebuilds for `aarch64-linux` and Darwin?

No, `ffmpeg` is still being built as a dependency of other derivations, it is already cached. e.g. https://github.com/NixOS/nixpkgs/pull/182294/checks?check_run_id=7441423635
