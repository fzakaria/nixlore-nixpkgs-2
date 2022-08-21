From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] video-trimmer: init at 0.7.1
Date: Sun, 21 Aug 2022 18:12:03 +0000
Message-ID: <187730.rc950881858@nixpkgs.nixlore.dev>
In-Reply-To: <187730.patch.6b45d2a1d2c6@nixpkgs.nixlore.dev>
References: <187730@nixpkgs.nixlore.dev> <187730.patch.6b45d2a1d2c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187730#discussion_r950881858
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/video-trimmer/default.nix b/pkgs/applications/video/video-trimmer/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +  patches = [
> +    # The metainfo.xml file has a URL to a screenshot of the application,
> +    # unaccessible in the build's sandbox. We don't need the screenshot, so
> +    # it's best to remove it.
> +    ./remove-screenshot-metainfo.diff
> +  ];
> +
> +  preConfigure = ''

```suggestion
  postPatch = ''
```
