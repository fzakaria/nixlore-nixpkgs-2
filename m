From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kmousetool: init at 21.12.3
Date: Wed, 27 Apr 2022 15:14:05 +0000
Message-ID: <170594.rc859925733@nixpkgs.nixlore.dev>
In-Reply-To: <170594.patch.e2e571f6b93b@nixpkgs.nixlore.dev>
References: <170594@nixpkgs.nixlore.dev> <170594.patch.e2e571f6b93b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170594#discussion_r859925733
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/kmousetool.nix b/pkgs/applications/kde/kmousetool.nix
> @@ -0,0 +1,35 @@
> [...]
> +mkDerivation {
> +  pname = "kmousetool";
> +  meta = {
> +    homepage = "https://github.com/KDE/kmousetool";
> +    description = "Program that clicks the mouse for you";
> +    license = with lib.licenses; [ gpl2 fdl12 ];
> +    maintainers = [ lib.maintainers.jayesh-bhoot ];
> +  };

meta should be last.
