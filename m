From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/toplevel: only pass `kernelParams` if `boot.kernel.enable`
Date: Fri, 04 Aug 2023 11:57:43 +0000
Message-ID: <246775.c1665494156@nixpkgs.nixlore.dev>
In-Reply-To: <246775@nixpkgs.nixlore.dev>
References: <246775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246775#issuecomment-1665494156
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Even better the whole conditional that it's part of would become a `config = mkIf config.boot.kernel.enable {` type of deal if I'm not mistaken.

Done. Hopefully this is what you meant :)
