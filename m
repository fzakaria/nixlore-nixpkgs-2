From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wails: init at 2.0.0-beta.33
Date: Sun, 06 Mar 2022 15:27:10 +0000
Message-ID: <162947.c1059983175@nixpkgs.nixlore.dev>
In-Reply-To: <162947@nixpkgs.nixlore.dev>
References: <162947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162947#issuecomment-1059983175
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Wails can work on macOS, but I've not used it there, and the dependencies are different

Then `meta.broken` should be used instead:

https://nixos.org/manual/nixpkgs/stable/index.html#sec-allow-unsupported-system

> The difference between a package being unsupported on some system and being broken is admittedly a bit fuzzy. If a program ought to work on a certain platform, but doesn’t, the platform should be included in meta.platforms, but marked as broken with e.g. meta.broken = !hostPlatform.isWindows
