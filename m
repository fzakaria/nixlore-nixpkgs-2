From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] caster-soundboard: init at unstable-2019-9-28
Date: Mon, 07 Nov 2022 23:25:42 +0000
Message-ID: <89714.rc1015995176@nixpkgs.nixlore.dev>
In-Reply-To: <89714.patch.16cb4fe39ad2@nixpkgs.nixlore.dev>
References: <89714@nixpkgs.nixlore.dev> <89714.patch.16cb4fe39ad2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89714#discussion_r1015995176
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/caster-soundboard/default.nix b/pkgs/applications/audio/caster-soundboard/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    gst_all_1.gst-plugins-good
> +    gst_all_1.gst-plugins-bad
> +    gst_all_1.gst-plugins-ugly
> +  ];
> +  nativeBuildInputs = [ qmake ];
> +
> +  enableParallelBuilding = true;
> +

```suggestion
```
done by qmake
