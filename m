From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: krita crashing with "No GSettings schemas are installed on the system"
Date: Tue, 05 May 2026 18:50:03 +0000
Message-ID: <201498.c4382091683@nixpkgs.nixlore.dev>
In-Reply-To: <201498@nixpkgs.nixlore.dev>
References: <201498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201498#issuecomment-4382091683
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On my machine my Krita is crashing whenever I try to paste. No matter if I run it from nix-shell, installed system wide, or through flatpak it still crashes. Does Krita really needs a "pure environment"? This is definitely a rare Krita bug that NixOS just happens to trigger.

If it also crashes when using flatpak or appimage it's not a nix bug. And I don't think it's due to "pure environment" either. 

Krita's copy-paste handling implementation is pretty fragile and often triggers assertion if the content in the clipboard isn't in a format it likes, which might be caused by your desktop environment

Please open a new issue for it if you think it's a bug on NixOS, or a bug report at [krita artists](https://krita-artists.org/) if you think it's a krita bug, thanks!
