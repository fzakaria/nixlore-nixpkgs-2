From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: apply patch to fix youtube DASH streams
Date: Mon, 13 Mar 2023 23:44:58 +0000
Message-ID: <221071.rc1134725384@nixpkgs.nixlore.dev>
In-Reply-To: <221071.patch.e36ea6fb75f7@nixpkgs.nixlore.dev>
References: <221071@nixpkgs.nixlore.dev> <221071.patch.e36ea6fb75f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221071#discussion_r1134725384
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
> @@ -93,7 +94,16 @@ in stdenv.mkDerivation (self: {
> [...]
> +      # fixes EDL error on youtube DASH streams (mpv #11392)
> +      # to be removed on next release
> +      url = "https://patch-diff.githubusercontent.com/raw/mpv-player/mpv/pull/11398.patch";
> +      sha256 = "sha256-MGXU1L5OSxY5bdEpu9vHngnRXMr7WHeHWuamhjcUD4A=";
> +    })
> +  ];
> +
> +    postPatch = ''

```suggestion
```

Reconfigure your editor.
