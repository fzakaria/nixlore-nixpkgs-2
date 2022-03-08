From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wapanel: init at 1.1.0
Date: Tue, 08 Mar 2022 17:14:27 +0000
Message-ID: <157911.rc821887804@nixpkgs.nixlore.dev>
In-Reply-To: <157911.rc820712177@nixpkgs.nixlore.dev>
References: <157911@nixpkgs.nixlore.dev> <157911.rc820712177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157911#discussion_r821887804
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/wapanel/default.nix b/pkgs/applications/misc/wapanel/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    owner = "Firstbober";
> +    repo = "wapanel";
> +    rev = version;
> +    hash = "sha256-sqVH/XXFIEdB3b19eHj0gqN/hjEltxKisT/UAdMmmXA=";
> +    fetchSubmodules = true;
> +  };
> +
> +  # Change to `true` once ToruNiina/toml11 is packaged

Sure, I had a derivation for it but forgot to merge it in this PR.
