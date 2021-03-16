From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kodi.packages: refactor, netflix: init at 1.14.1
Date: Tue, 16 Mar 2021 12:37:24 +0000
Message-ID: <116493.rc595128316@nixpkgs.nixlore.dev>
In-Reply-To: <116493.rc594963999@nixpkgs.nixlore.dev>
References: <116493@nixpkgs.nixlore.dev> <116493.rc594963999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116493#discussion_r595128316
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi-packages/certifi/default.nix b/pkgs/applications/video/kodi-packages/certifi/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +  passthru.updateScript = addonUpdateScript {
> +    attrPath = "kodi.packages.certifi";
> +  };
> +
> +  meta = with lib; {
> +    homepage = "https://certifi.io";
> +    description = "Python package for providing Mozilla's CA Bundle";

Many plugins in `kodi` do not have maintainers. I wonder if existing `kodi` maintainers are willing to join a team and take care of these packages... :thinking:
