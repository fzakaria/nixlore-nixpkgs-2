From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Minimal/bootstrappable Linux stdenv
Date: Mon, 23 Feb 2026 19:25:43 +0000
Message-ID: <123095.c3946838020@nixpkgs.nixlore.dev>
In-Reply-To: <123095@nixpkgs.nixlore.dev>
References: <123095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123095#issuecomment-3946838020
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should probably be kept open, as only the `x86_64-linux` bootstrap is complete. I recognize stuff like an `aarch64-linux` bootstrap hasn't even been started yet, but I think it's valuable to keep this issue open until at least all the Tier 2 platforms have been bootstrapped (and I don't think it's inappropriate to keep it open until Tier 3 is complete).

Also notably: `pkgsi686Linux` is used by 64-bit wine. This means that wine isn't exclusively using the full source bootstrap.
