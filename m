From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pubnubsub-handler: init at 1.0.9
Date: Sat, 16 Jan 2021 18:04:30 +0000
Message-ID: <109556.rc558987429@nixpkgs.nixlore.dev>
In-Reply-To: <109556.patch.7c1f97917f30@nixpkgs.nixlore.dev>
References: <109556@nixpkgs.nixlore.dev> <109556.patch.7c1f97917f30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109556#discussion_r558987429
X-GitHub-Login: SuperSandro2000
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

Is this a test issue or a problem with the code itself? Maybe we should require an older version to not ship broken packages.
