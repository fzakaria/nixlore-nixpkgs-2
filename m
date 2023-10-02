From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: chromiumDev
Date: Mon, 02 Oct 2023 17:03:54 +0000
Message-ID: <253497.c1743417563@nixpkgs.nixlore.dev>
In-Reply-To: <253497@nixpkgs.nixlore.dev>
References: <253497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253497#issuecomment-1743417563
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Artturin @FliegendeWurst is `chromiumDev` cached? I'm on "Linux 6.1.55, NixOS, 23.11 (Tapir), 23.11pre530560.f5892ddac112" right now. For some reason, it's been more than six hours and the package is still not built.

Quoting https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/browsers/chromium/README.md

> chromiumBeta and chromiumDev: For testing purposes only (not build on Hydra). We use these channels for testing and to fix build errors in advance so that chromium updates are trivial and can be merged fast.

Building Chromium easily takes 12 hours or more.
