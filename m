From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Anki-bin: fatal runtime error when start with `QT_QPA_PLATFORMTHEME=qt5ct`
Date: Thu, 03 Aug 2023 15:13:46 +0000
Message-ID: <246960.c1664172451@nixpkgs.nixlore.dev>
In-Reply-To: <246960@nixpkgs.nixlore.dev>
References: <246960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246960#issuecomment-1664172451
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that `anki-bin` is an atrocious package. It's just an FHSEnv around a fat tarball; all of anki-bin's major libraries (including qt6) come from the fat tarball, not from Nixpkgs.

It breaking in such ...unique ways is somewhat expected.
