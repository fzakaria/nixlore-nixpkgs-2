From: "srid" <srid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: Add official tailwindcss plugins
Date: Fri, 14 Jan 2022 23:40:31 +0000
Message-ID: <153677.c1013544378@nixpkgs.nixlore.dev>
In-Reply-To: <153677@nixpkgs.nixlore.dev>
References: <153677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153677#issuecomment-1013544378
X-GitHub-Login: srid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm closing because obviously it is not working, but someone feel free pick it up. I had to fix that postcss issue by fixing NODE_PATH:

https://github.com/srid/tailwind-nix/blob/e27e11a66ae26533b265eb826eec357fbf481c92/flake.nix#L20-L29
