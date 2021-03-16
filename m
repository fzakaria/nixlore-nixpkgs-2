From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kodi.packages: refactor, netflix: init at 1.14.1
Date: Tue, 16 Mar 2021 08:45:33 +0000
Message-ID: <116493.rc594963801@nixpkgs.nixlore.dev>
In-Reply-To: <116493.patch.dd0d4cade891@nixpkgs.nixlore.dev>
References: <116493@nixpkgs.nixlore.dev> <116493.patch.dd0d4cade891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116493#discussion_r594963801
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi-packages/controllers/default.nix b/pkgs/applications/video/kodi-packages/controllers/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +    repo = "kodi-game-controllers";
> +    rev = "01acb5b6e8b85392b3cb298b034aadb1b24ccf18";
> +    sha256 = "0sbc0w0fwbp7rbmbgb6a1kglhnn5g85hijcbbvf5x6jdq9v3f1qb";
> +  };
> +
> +  meta = with lib; {
> +    description = "Add support for different gaming controllers.";
> +    platforms = platforms.all;

Missing license.
