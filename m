From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] terraform-providers: cleanup
Date: Thu, 26 May 2022 17:31:09 +0000
Message-ID: <174710.rc882911539@nixpkgs.nixlore.dev>
In-Reply-To: <174710.patch.e7d81f2239bc@nixpkgs.nixlore.dev>
References: <174710@nixpkgs.nixlore.dev> <174710.patch.e7d81f2239bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174710#discussion_r882911539
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/default.nix b/pkgs/applications/networking/cluster/terraform-providers/default.nix
> @@ -70,40 +70,9 @@ let
> [...]
> -      runscope = archived "2022/01";
> -      segment = removed "2022/01";
> -      softlayer = archived "2022/01";
> -      telefonicaopencloud = archived "2022/01";
> -      teleport = removed "2022/01";
> -      terraform = archived "2022/01";
> -      ultradns = archived "2022/01";
> -      vthunder = throw "provider was renamed to thunder on 2022/01";

Ok because 22.05 got forked off
