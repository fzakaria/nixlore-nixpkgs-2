From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] config.allowAliases: add NIXPKGS_ALLOW_ALIASES to have an easy way to
Date: Thu, 17 Nov 2022 16:41:28 +0000
Message-ID: <201619.c1318909241@nixpkgs.nixlore.dev>
In-Reply-To: <201619@nixpkgs.nixlore.dev>
References: <201619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201619#issuecomment-1318909241
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i think one of the reasons we have many alias usages in nixpkgs is because it's not easy to disable aliases

Isn't it for backwards compatibility or to help the user find packages more easily ? as such there is little incentive to disable aliases (why would you ?). I think it's just a matter of people not knowing about it, rather than not knowing how to disable.

I am also not very enthusiast of adding new environment variables.
