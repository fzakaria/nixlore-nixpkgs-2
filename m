From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kodi.packages: refactor, netflix: init at 1.14.1
Date: Tue, 16 Mar 2021 08:44:32 +0000
Message-ID: <116493.rc594963073@nixpkgs.nixlore.dev>
In-Reply-To: <116493.patch.e0b04570fecb@nixpkgs.nixlore.dev>
References: <116493@nixpkgs.nixlore.dev> <116493.patch.e0b04570fecb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116493#discussion_r594963073
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi-packages/netflix/default.nix b/pkgs/applications/video/kodi-packages/netflix/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    inputstreamhelper
> +    requests
> +    myconnpy
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/CastagnaIT/plugin.video.netflix";
> +    description = "Netflix VOD Services Add-on";

Missing maintainer.
