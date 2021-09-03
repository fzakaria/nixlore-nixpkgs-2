From: "pimeys" <pimeys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.prisma: init at 2.30.0
Date: Fri, 03 Sep 2021 08:34:07 +0000
Message-ID: <135934.c912363430@nixpkgs.nixlore.dev>
In-Reply-To: <135934@nixpkgs.nixlore.dev>
References: <135934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135934#issuecomment-912363430
X-GitHub-Login: pimeys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I slept over this, and if the nix guideline is to not package node libraries, right now the only way to use the client using nix is to set the same binary/library variables in `shell.nix`, pointing to the correct package... Not the greatest experience I'd say.
