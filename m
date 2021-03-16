From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kodi.packages: refactor, netflix: init at 1.14.1
Date: Tue, 16 Mar 2021 12:37:15 +0000
Message-ID: <116493.rc595128209@nixpkgs.nixlore.dev>
In-Reply-To: <116493.rc594963801@nixpkgs.nixlore.dev>
References: <116493@nixpkgs.nixlore.dev> <116493.rc594963801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116493#discussion_r595128209
X-GitHub-Login: aanderse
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

The original author would have to speak to that. I'll track down the license in a future PR. Will leave as is for now.
