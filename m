From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Musescore 4.1.0 segfault on launch
Date: Wed, 26 Jul 2023 09:52:23 +0000
Message-ID: <244409.c1651405318@nixpkgs.nixlore.dev>
In-Reply-To: <244409@nixpkgs.nixlore.dev>
References: <244409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244409#issuecomment-1651405318
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Posted the backtrace and also confirmed it crashes on my laptop as well, also running nixos with kde but on wayland.

Do you set `QT_QPA_PLATFORM` in your environment? Musescore is wrapped with `--set-default QT_QPA_PLATFORM xcb`.
