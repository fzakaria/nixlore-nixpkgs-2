From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] chromium: cross compilation support
Date: Thu, 19 Oct 2023 00:59:58 +0000
Message-ID: <229265.c1769726272@nixpkgs.nixlore.dev>
In-Reply-To: <229265@nixpkgs.nixlore.dev>
References: <229265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229265#issuecomment-1769726272
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This increased the build steps and build time for non cross-compilation (e.g. `chromium.browser`) by _a lot_.
We are talking ~54000 vs ~85000 (and lately ~95000, showing a trend that suggests it gets even worse with each release).

It almost feels like we are building certain things twice.

Would you mind looking into this again @amjoseph-nixpkgs?

Edit: Wait. Are we cross-compiling to the same architecture if not invoked by `pkgsCross`?
