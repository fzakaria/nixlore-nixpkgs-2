From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystalline: init at 0.7.0
Date: Mon, 10 Oct 2022 21:57:06 +0000
Message-ID: <163021.c1273853241@nixpkgs.nixlore.dev>
In-Reply-To: <163021@nixpkgs.nixlore.dev>
References: <163021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163021#issuecomment-1273853241
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New issues tho: crystalline uses version_from_shard which [requires a shard.yml](https://github.com/hugopl/version_from_shard) but we are using a shards.nix here I suppose is the issue? You could patch it I guess…
