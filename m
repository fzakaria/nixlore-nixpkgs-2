From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins.nvim-treesitter: follow up to #198606
Date: Fri, 04 Nov 2022 13:10:36 +0000
Message-ID: <199081.c1303521668@nixpkgs.nixlore.dev>
In-Reply-To: <199081@nixpkgs.nixlore.dev>
References: <199081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199081#issuecomment-1303521668
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> there is a little too much `lib.*`s now, im wondering if i should just add an `inherit (lib)`

I don't mind but if you want to change it I'd rather add a local ``with lib`` than maintaining a list of inherits.
