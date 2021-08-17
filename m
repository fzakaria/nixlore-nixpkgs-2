From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packages-config: refactor and simplification
Date: Tue, 17 Aug 2021 19:05:40 +0000
Message-ID: <113713.c900558278@nixpkgs.nixlore.dev>
In-Reply-To: <113713@nixpkgs.nixlore.dev>
References: <113713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113713#issuecomment-900558278
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should merge this as-is until we find a better solution.

I tried recursing into emacs.pkgs but nix-env doesn't seem to want to recurse into a drv which seems sensible.
