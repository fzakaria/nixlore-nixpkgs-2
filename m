From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Zen tweaks
Date: Thu, 25 Nov 2021 11:58:26 +0000
Message-ID: <147232.rc756827061@nixpkgs.nixlore.dev>
In-Reply-To: <147232.patch.9a94139d343a@nixpkgs.nixlore.dev>
References: <147232@nixpkgs.nixlore.dev> <147232.patch.9a94139d343a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147232#discussion_r756827061
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/cfs-zen-tweaks/default.nix b/pkgs/os-specific/linux/cfs-zen-tweaks/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    owner = "igo95862";
> +    repo = "cfs-zen-tweaks";
> +    rev = version;
> +    sha256 = "HRR2tdjNmWyrpbcMlihSdb/7g/tHma3YyXogQpRCVyo=";
> +  };
> +
> +  postPatch = ''
> +    patchShebangs .

Which files exactly?
