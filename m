From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metersLv2: refactor
Date: Sun, 09 Jan 2022 20:45:46 +0000
Message-ID: <153725.rc780829722@nixpkgs.nixlore.dev>
In-Reply-To: <153725.patch.6ce11c544143@nixpkgs.nixlore.dev>
References: <153725@nixpkgs.nixlore.dev> <153725.patch.6ce11c544143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153725#discussion_r780829722
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/meters_lv2/default.nix b/pkgs/applications/audio/meters_lv2/default.nix
> @@ -1,46 +1,56 @@
> [...]
> -      homepage = "http://x42.github.io/meters.lv2/";
> -      maintainers = with maintainers; [ ehmry ];
> -      license = licenses.gpl2;
> -      platforms = platforms.linux;
> -    };
> +  meta = with lib; {
> +    description = "Collection of audio level meters with GUI in LV2 plugin format";
> +    homepage = "http://x42.github.io/meters.lv2/";

```suggestion
    homepage = "https://x42.github.io/meters.lv2/";
```
