From: "pschmitt" <pschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-studio-plugins.obs-freeze-filter: init at 0.3.3
Date: Mon, 28 Aug 2023 13:26:34 +0000
Message-ID: <251613.rc1307424824@nixpkgs.nixlore.dev>
In-Reply-To: <251613.rc1307385912@nixpkgs.nixlore.dev>
References: <251613@nixpkgs.nixlore.dev> <251613.rc1307385912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251613#discussion_r1307424824
X-GitHub-Login: pschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-freeze-filter.nix b/pkgs/applications/video/obs-studio/plugins/obs-freeze-filter.nix
> @@ -0,0 +1,40 @@
> [...]
> +  meta = with lib; {
> +    description = "Plugin for OBS Studio to freeze a source using a filter";
> +    homepage = "https://github.com/exeldro/obs-freeze-filter";
> +    license = licenses.gpl2Only;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ pschmitt ];
> +  };
> +}

fc0e6da3781a8eabf960339dffff849d6c3cf508 :facepalm:
