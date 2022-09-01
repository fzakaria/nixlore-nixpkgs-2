From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Thu, 01 Sep 2022 20:45:18 +0000
Message-ID: <119132.rc961085467@nixpkgs.nixlore.dev>
In-Reply-To: <119132.rc847241203@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev> <119132.rc847241203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#discussion_r961085467
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mobilizon/default.nix b/pkgs/servers/mobilizon/default.nix
> @@ -7,17 +7,17 @@
>  , git
>  , cmake
>  , nixosTests
> +, srcOverride ? null

finalAttrs could probably be a good usecase here.
