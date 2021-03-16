From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kodi.packages: refactor, netflix: init at 1.14.1
Date: Tue, 16 Mar 2021 12:36:29 +0000
Message-ID: <116493.rc595127603@nixpkgs.nixlore.dev>
In-Reply-To: <116493.rc594962070@nixpkgs.nixlore.dev>
References: <116493@nixpkgs.nixlore.dev> <116493.rc594962070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116493#discussion_r595127603
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi-packages/pvr-hts/default.nix b/pkgs/applications/video/kodi-packages/pvr-hts/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  meta = with lib; {
> +    homepage = "https://github.com/kodi-pvr/pvr.hts";
> +    description = "Kodi's Tvheadend HTSP client addon";
> +    platforms = platforms.all;
> +    maintainers = with maintainers; [ cpages ];
> +  };
> +
> +}

I left code formatting as is for now. I would like to go through and run a code formatter over the whole thing at some point.
