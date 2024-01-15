From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable `config.strictDepsByDefault = true` by default
Date: Mon, 15 Jan 2024 21:40:44 +0000
Message-ID: <178468.c1892792347@nixpkgs.nixlore.dev>
In-Reply-To: <178468@nixpkgs.nixlore.dev>
References: <178468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178468#issuecomment-1892792347
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What are third parties exactly? Are (for example) users of `.override`, `.overrideAttrs` and `overlays = []` considered to be third-parties? I wonder if `nixpkgs` even provides a way to distinguish internal from external users.

I had an impression that external users are expected to pin to a particular revision of `nixpkgs` to get a reasonable build result. Otherwise users have to constantly adapt to internal changes like `gcc` updates, parameter additions and removals, package removal/deprecation and `.nix` file moves. Largest breakages are usually covered by release notes.
