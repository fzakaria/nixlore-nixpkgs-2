From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] v2raya: init at unstable-2022-02-06
Date: Wed, 13 Apr 2022 20:08:03 +0000
Message-ID: <158554.rc849853775@nixpkgs.nixlore.dev>
In-Reply-To: <158554.patch.105528cfad1e@nixpkgs.nixlore.dev>
References: <158554@nixpkgs.nixlore.dev> <158554.patch.105528cfad1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158554#discussion_r849853775
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/v2raya/default.nix b/pkgs/tools/networking/v2raya/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +, v2ray-geoip
> +, v2ray-domain-list-community
> +, symlinkJoin
> +}:
> +let
> +  pname = "v2raya";
> +  version = "unstable-2022-02-06";
> +  git-rev = "da65d2b4d7c9b2c1646583c02b4e90e4ab15c511";

Can be moved into fetchFromGitHub and referenced with src.rev
