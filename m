From: "max-amb" <max-amb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nwg-look: init at v0.2.4
Date: Sun, 10 Sep 2023 09:26:47 +0000
Message-ID: <247157.rc1320732518@nixpkgs.nixlore.dev>
In-Reply-To: <247157.rc1320525070@nixpkgs.nixlore.dev>
References: <247157@nixpkgs.nixlore.dev> <247157.rc1320525070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247157#discussion_r1320732518
X-GitHub-Login: max-amb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nwg-look/default.nix b/pkgs/applications/misc/nwg-look/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +
> +buildGoModule rec {
> +  pname = "nwg-look";
> +  version = "0.2.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "nwg-piotr";
> +    repo = pname;

Do you want me to create a pr for this change or is it not that much of an issue?
