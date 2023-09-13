From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] php: add new Composer builder
Date: Wed, 13 Sep 2023 12:50:02 +0000
Message-ID: <248184.rc1324463752@nixpkgs.nixlore.dev>
In-Reply-To: <248184.patch.1173a34d151b@nixpkgs.nixlore.dev>
References: <248184@nixpkgs.nixlore.dev> <248184.patch.1173a34d151b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248184#discussion_r1324463752
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/pkgs/composer-local-repo-plugin.nix b/pkgs/build-support/php/pkgs/composer-local-repo-plugin.nix
> @@ -0,0 +1,112 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Composer local repo plugin for Composer";
> +    license = lib.licenses.mit;
> +    homepage = "https://github.com/nix-community/composer-local-repo-plugin";
> +    maintainers = lib.teams.php.members;

if I'm not wrong, this is new and this has still reference to php members team: https://github.com/NixOS/nixpkgs/blob/master/maintainers/team-list.nix#L728-L743 ? Same for everything else.
