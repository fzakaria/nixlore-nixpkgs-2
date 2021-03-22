From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi.packages.a4ksubtitles: init at 2.3.0
Date: Mon, 22 Mar 2021 09:11:38 +0000
Message-ID: <117163.rc598536533@nixpkgs.nixlore.dev>
In-Reply-To: <117163.rc598400111@nixpkgs.nixlore.dev>
References: <117163@nixpkgs.nixlore.dev> <117163.rc598400111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117163#discussion_r598536533
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi-packages/a4ksubtitles/default.nix b/pkgs/applications/video/kodi-packages/a4ksubtitles/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    requests
> +    vfs-libarchive
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://a4k-openproject.github.io/a4kSubtitles/";
> +    description = "Multi-Source Subtitles Addon";
> +    license = licenses.mit;

The changelog should probably point to the tagged file.
