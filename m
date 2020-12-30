From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: anki-bin: CJK characters are displayed as rectangles
Date: Wed, 30 Dec 2020 11:30:34 +0000
Message-ID: <107874.c752438514@nixpkgs.nixlore.dev>
In-Reply-To: <107874@nixpkgs.nixlore.dev>
References: <107874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107874#issuecomment-752438514
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, I am able to reproduce that on macOS. Only with --pure.

Anki is a GUI app though, comes with its own libraries and I think it can display the characters but the font just doesn't seem to define those characters' looks.

Fonts in terminal apps are handled by the emulator and would be the same no matter how you run the TUI program.

I'd recommend opening a new issue either way.
