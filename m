From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmk: 0.0.45 -> 0.0.52
Date: Thu, 24 Jun 2021 19:35:31 +0000
Message-ID: <127863.c867900340@nixpkgs.nixlore.dev>
In-Reply-To: <127863@nixpkgs.nixlore.dev>
References: <127863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127863#issuecomment-867900340
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This can be worked out by overriding package `src`. As long as dependencies are the same, nix package can build their tree too.

But it should be almost the same as rewriting the `qmk clone` functionality.

> It doesn't. We still can't build the firmware with current `qmk_cli` though.

Then it is not the reason why `qmk cli` can't compile the firmwares.
