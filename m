From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kodi.packages: refactor, netflix: init at 1.14.1
Date: Tue, 16 Mar 2021 12:37:08 +0000
Message-ID: <116493.rc595128107@nixpkgs.nixlore.dev>
In-Reply-To: <116493.rc594963555@nixpkgs.nixlore.dev>
References: <116493@nixpkgs.nixlore.dev> <116493.rc594963555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116493#discussion_r595128107
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi-packages/inputstreamhelper/default.nix b/pkgs/applications/video/kodi-packages/inputstreamhelper/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +  passthru.updateScript = addonUpdateScript {
> +    attrPath = "kodi.packages.inputstreamhelper";
> +  };
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/emilsvennesson/script.module.inputstreamhelper";
> +    description = "A simple Kodi module that makes life easier for add-on developers relying on InputStream based add-ons and DRM playback";

Many plugins in `kodi` do not have maintainers. I wonder if existing `kodi` maintainers are willing to join a team and take care of these packages... :thinking:
