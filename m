From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jay: init at unstable-2022-10-10
Date: Sun, 13 Nov 2022 00:31:43 +0000
Message-ID: <197552.rc1020822400@nixpkgs.nixlore.dev>
In-Reply-To: <197552.patch.7fb128c15a17@nixpkgs.nixlore.dev>
References: <197552@nixpkgs.nixlore.dev> <197552.patch.7fb128c15a17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197552#discussion_r1020822400
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/jay/default.nix b/pkgs/applications/window-managers/jay/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  ];
> +
> +  RUSTC_BOOTSTRAP = 1;
> +
> +  checkFlags = [
> +    "--skip rect::tests::rects_to_bands" #
> +    "--skip rect::tests::rects_to_bands2" #
> +  ]; # both fail

```suggestion
    # tests fail ...
    "--skip rect::tests::rects_to_bands"
    "--skip rect::tests::rects_to_bands2"
  ];
```
But why?
