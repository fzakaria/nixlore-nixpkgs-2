From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kodi.packages: refactor, netflix: init at 1.14.1
Date: Tue, 16 Mar 2021 08:43:02 +0000
Message-ID: <116493.rc594962070@nixpkgs.nixlore.dev>
In-Reply-To: <116493.patch.dd0d4cade891@nixpkgs.nixlore.dev>
References: <116493@nixpkgs.nixlore.dev> <116493.patch.dd0d4cade891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116493#discussion_r594962070
X-GitHub-Login: SuperSandro2000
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

```suggestion
  };
}
```
