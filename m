From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3: improve cross-compilation of extension modules, fixes #91171
Date: Sun, 21 Jun 2020 11:33:29 +0000
Message-ID: <91178.c647115956@nixpkgs.nixlore.dev>
In-Reply-To: <91178@nixpkgs.nixlore.dev>
References: <91178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91178#issuecomment-647115956
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Downside of this approach is that it only works in a `nix-build` or `nix-shell`.

This is not really a regression compilers don't work outside the `nix-shell` anyway.
