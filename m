From: "roastiek" <roastiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_alsa-ucm-conf:_backport_upstream_fix_for_https:?= =?utf-8?q?//github.com/alsa-proj=E2=80=A6?=
Date: Sun, 05 Dec 2021 20:50:36 +0000
Message-ID: <148481.c986297900@nixpkgs.nixlore.dev>
In-Reply-To: <148481@nixpkgs.nixlore.dev>
References: <148481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148481#issuecomment-986297900
X-GitHub-Login: roastiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Technically, rebuild-the-world should not be needed, only pulseaudio or pipewire and changing the package in their services.
Or just set *hidden* evn variable `ALSA_CONFIG_UCM2`.

But yes, fixing it for others directly in nixpkgs is the best way.
