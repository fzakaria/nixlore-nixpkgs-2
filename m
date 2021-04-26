From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgit-fish: init 0.0.0
Date: Mon, 26 Apr 2021 07:34:56 +0000
Message-ID: <120673.rc620042087@nixpkgs.nixlore.dev>
In-Reply-To: <120673.patch.16e9a584c4ba@nixpkgs.nixlore.dev>
References: <120673@nixpkgs.nixlore.dev> <120673.patch.16e9a584c4ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120673#discussion_r620042087
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/forgit.nix b/pkgs/shells/fish/plugins/forgit.nix
> @@ -0,0 +1,20 @@
> [...]
> +    owner = "wfxr";
> +    repo = "forgit";
> +    rev = "7806fc3ab37ac479c315eb54b164f67ba9ed17ea";
> +    sha256 = "sha256-a7wjuqXe3+y5zlgSLk5J31WoORbieFimvtr0FQHRY5M=";
> +  };
> +
> +  meta = with lib; {
> +    description = "";

Missing description.

Just copy the one from GitHub (maybe without the zzz emoji tho)
