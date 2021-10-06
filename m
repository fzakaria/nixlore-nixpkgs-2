From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add list of supported systems
Date: Wed, 06 Oct 2021 07:37:19 +0000
Message-ID: <140428.rc722965306@nixpkgs.nixlore.dev>
In-Reply-To: <140428.patch.57cd240530f5@nixpkgs.nixlore.dev>
References: <140428@nixpkgs.nixlore.dev> <140428.patch.57cd240530f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140428#discussion_r722965306
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/supported.nix b/lib/systems/supported.nix
> @@ -0,0 +1,24 @@
> [...]
> +    "x86_64-darwin"
> +  ];
> +
> +  tier3 = [
> +    "armv6l-linux"
> +    "armv7l-linux"
> +    "i686-linux"
> +    "mipsel-linux"

aarch64-darwin is missing here but mipsel appeared instead.
