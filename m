From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmopolitan: init at 0.3
Date: Sat, 20 Mar 2021 19:17:21 +0000
Message-ID: <114628.rc598149037@nixpkgs.nixlore.dev>
In-Reply-To: <114628.patch.5203f119314b@nixpkgs.nixlore.dev>
References: <114628@nixpkgs.nixlore.dev> <114628.patch.5203f119314b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114628#discussion_r598149037
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cosmopolitan/default.nix b/pkgs/development/libraries/cosmopolitan/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +    '';
> +  };
> +
> +  meta = with lib; {
> +    homepage = "https://justine.lol/cosmopolitan/";
> +    description = "Your build-once run-anywhere c library";
> +    platforms = platforms.x86_64;
> +    badPlatforms = platforms.darwin;

broken is more common but not sure if one or the other preferred.
