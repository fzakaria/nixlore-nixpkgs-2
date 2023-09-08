From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jq: 1.6 -> 1.7
Date: Fri, 08 Sep 2023 10:33:22 +0000
Message-ID: <246515.c1711449820@nixpkgs.nixlore.dev>
In-Reply-To: <246515@nixpkgs.nixlore.dev>
References: <246515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246515#issuecomment-1711449820
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can [tell](https://github.com/jqlang/jq/issues/2885#issuecomment-1711448804) this is a locale problem, so Nix builds should not be affected. Are you building with the [sandbox](https://nixos.org/manual/nix/stable/command-ref/conf-file.html#conf-sandbox) enabled?
