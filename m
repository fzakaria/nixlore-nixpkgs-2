From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pubnubsub-handler: init at 1.0.9
Date: Sat, 16 Jan 2021 18:09:17 +0000
Message-ID: <109556.rc558989275@nixpkgs.nixlore.dev>
In-Reply-To: <109556.rc558987429@nixpkgs.nixlore.dev>
References: <109556@nixpkgs.nixlore.dev> <109556.rc558987429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109556#discussion_r558989275
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pubnub/default.nix b/pkgs/development/python-modules/pubnub/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    pycryptodomex
> +    pytest-asyncio
> +    pytestCheckHook
> +    pytest-vcr
> +
> +  ];
> +
> +  # Some tests don't pass with recent releases of tornado/twisted

from the comment, it sounds like the tornado updates broke the test suite.

This is a wide spread issue within the python ecosystem in general.

Generally upstreams will just pin tornado or other dependencies to small range, at the cost of being potentially incompatible with other package installations
