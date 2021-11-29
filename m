From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Jellyfish: init at 2.3.0
Date: Mon, 29 Nov 2021 20:01:39 +0000
Message-ID: <143066.rc758693911@nixpkgs.nixlore.dev>
In-Reply-To: <143066.patch.6f2af57d862b@nixpkgs.nixlore.dev>
References: <143066@nixpkgs.nixlore.dev> <143066.patch.6f2af57d862b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143066#discussion_r758693911
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/jellyfish/default.nix b/pkgs/applications/science/biology/jellyfish/default.nix
> @@ -21,9 +29,9 @@ stdenv.mkDerivation rec {
> [...]
>          '';
>          branch = "master";
> -        homepage = "https://github.com/gmarcais/Jellyfish";
> -        downloadPage = "https://github.com/gmarcais/Jellyfish/releases";
> -        changelog = "https://github.com/gmarcais/Jellyfish/blob/master/CHANGES";
> +        homepage = "https://github.com/${owner}/${repo}";
> +        downloadPage = "https://github.com/${owner}/${repo}/releases";
> +        changelog = "https://github.com/${owner}/${repo}/blob/master/CHANGES";

Please revert this. Clickable links make researching things way easier.
