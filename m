From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abuse: init at 0.8
Date: Fri, 29 Jan 2021 17:11:36 +0000
Message-ID: <109064.rc566969019@nixpkgs.nixlore.dev>
In-Reply-To: <109064.rc555456711@nixpkgs.nixlore.dev>
References: <109064@nixpkgs.nixlore.dev> <109064.rc555456711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109064#discussion_r566969019
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/abuse/abuse.sh b/pkgs/games/abuse/abuse.sh
> @@ -0,0 +1,18 @@
> +#! @shell@
> +
> +if grep datadir ~/.abuse/abuserc &>/dev/null; then

I now checked. grep is in the set of required packages ([nixos/modules/config/system-path.nix]). So I consider this issue to be resolved. :-)
