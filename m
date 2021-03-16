From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kodi.packages: refactor, netflix: init at 1.14.1
Date: Tue, 16 Mar 2021 12:35:53 +0000
Message-ID: <116493.rc595127130@nixpkgs.nixlore.dev>
In-Reply-To: <116493.rc594961165@nixpkgs.nixlore.dev>
References: <116493@nixpkgs.nixlore.dev> <116493.rc594961165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116493#discussion_r595127130
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi-packages/urllib3/default.nix b/pkgs/applications/video/kodi-packages/urllib3/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +  passthru.updateScript = addonUpdateScript {
> +    attrPath = "kodi.packages.urllib3";
> +  };
> +
> +  meta = with lib; {
> +    homepage = "https://urllib3.readthedocs.io/en/latest/";
> +    description = "HTTP library with thread-safe connection pooling, file post, and more";

Many plugins in `kodi` do not have maintainers. I wonder if existing `kodi` maintainers are willing to join a team and take care of these packages... :thinking:
