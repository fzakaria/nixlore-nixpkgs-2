From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.strawberry-graphql: init at 0.125.0
Date: Mon, 15 Aug 2022 09:33:46 +0000
Message-ID: <185838.rc945566486@nixpkgs.nixlore.dev>
In-Reply-To: <185838.patch.dd9fe977708d@nixpkgs.nixlore.dev>
References: <185838@nixpkgs.nixlore.dev> <185838.patch.dd9fe977708d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185838#discussion_r945566486
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/strawberry-graphql/default.nix b/pkgs/development/python-modules/strawberry-graphql/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    owner = "strawberry-graphql";
> +    repo = "strawberry";
> +    rev = version;
> +    sha256 = "sha256-NBQ7/h27WnyAX5KnonBzL4ExipRP5OhT5UyDNjb8wPQ=";
> +  };
> +
> +  patches = [
> +    ./fix_cached_property.patch

Is this from an upstream commit? If so please fetch that. Otherwise we should try to upstream it.
