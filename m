From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zerobin: update to v1.0.5
Date: Sat, 13 Mar 2021 11:45:25 +0000
Message-ID: <98734.rc593740981@nixpkgs.nixlore.dev>
In-Reply-To: <98734.rc588857837@nixpkgs.nixlore.dev>
References: <98734@nixpkgs.nixlore.dev> <98734.rc588857837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98734#discussion_r593740981
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/zerobin/default.nix b/pkgs/applications/networking/zerobin/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +    # relax version constraints of some dependencies
> +    substituteInPlace setup.cfg \
> +      --replace "bleach==3.1.5" "bleach>=3.1.5,<4" \
> +      --replace "bottle==0.12.18" "bottle>=0.12.18,<1" \
> +      --replace "Paste==3.4.3" "Paste>=3.4.3,<4"
> +  '';
> +  buildPhase = ''

Is it a suggestion?
