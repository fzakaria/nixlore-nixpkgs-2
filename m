From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtwebengine, webkitgtk: try harder to avoid timeouts
Date: Sun, 18 Apr 2021 08:07:28 +0000
Message-ID: <119777.c821952270@nixpkgs.nixlore.dev>
In-Reply-To: <119777@nixpkgs.nixlore.dev>
References: <119777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119777#issuecomment-821952270
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`meta.timeout` isn't 100% reliable (perhaps [here](https://github.com/NixOS/hydra/issues/591)); the `anki`-triggered build above is another example (10h instead of 24h).  But again, [the previous attempt](https://hydra.nixos.org/build/141506606) of the same build timed out even after 24h, so why not increase the chances.  I took the 48h from chromium.
