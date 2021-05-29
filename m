From: "colinxs" <colinxs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] neovimUtils: pass plugin config with plugin
Date: Sat, 29 May 2021 01:19:16 +0000
Message-ID: <120445.c850744013@nixpkgs.nixlore.dev>
In-Reply-To: <120445@nixpkgs.nixlore.dev>
References: <120445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120445#issuecomment-850744013
X-GitHub-Login: colinxs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just chiming in as someone that's been watching this PR:

1) What about having both `extraConfig` and `extraConfigFirst`, similar to how the ZSH HM module does it? Perhaps that would appease both parties (but if given only one option I would agree that putting it after the plugins makes more sense).
2) Given the choice between a better design and no breakages, I would prefer the better design. I think breakages are okay between point releases (i.e. if you're following `nixpkgs-unstable` expect the occasional breaking change).
