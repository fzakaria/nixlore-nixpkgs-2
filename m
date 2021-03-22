From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi.packages.a4ksubtitles: init at 2.3.0
Date: Mon, 22 Mar 2021 03:12:32 +0000
Message-ID: <117163.rc598400111@nixpkgs.nixlore.dev>
In-Reply-To: <117163.patch.f875d996fb2c@nixpkgs.nixlore.dev>
References: <117163@nixpkgs.nixlore.dev> <117163.patch.f875d996fb2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117163#discussion_r598400111
X-GitHub-Login: drewrisinger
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

```suggestion
    license = licenses.mit;
    changelog = "https://github.com/a4k-openproject/a4kSubtitles/blob/master/CHANGELOG.md";
```
