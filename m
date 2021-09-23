From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Notifications and other popups are treated like "normal" windows on Plasma Wayland
Date: Thu, 23 Sep 2021 19:14:47 +0000
Message-ID: <118650.c926084703@nixpkgs.nixlore.dev>
In-Reply-To: <118650@nixpkgs.nixlore.dev>
References: <118650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118650#issuecomment-926084703
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i have seen this issue app_id issue on other wayland programs where the app_id is binname-wrapped

im also experimenting with changing the wrapper to move the wrapped binaries to `$out/.bin/binname` instead of `$out/bin/.binname-wrapped`. however that will require larger changes
