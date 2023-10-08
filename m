From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goodhosts: init at v1.1.1
Date: Sun, 08 Oct 2023 12:00:57 +0000
Message-ID: <256548.rc1349685613@nixpkgs.nixlore.dev>
In-Reply-To: <256548.patch.d75c2dbb23b9@nixpkgs.nixlore.dev>
References: <256548@nixpkgs.nixlore.dev> <256548.patch.d75c2dbb23b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256548#discussion_r1349685613
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/goodhosts/default.nix b/pkgs/tools/networking/goodhosts/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    "-s -w -X main.version=${version}"
> +  ];
> +
> +  postInstall = ''
> +    mv $out/bin/cli $out/bin/goodhosts
> +  '';
> +
> +  vendorHash = null;

```suggestion
  vendorHash = "sha256-pL1z8cfnzcmX5iMVHQJGXYmzGuf8bp4Txbqoh5wSPWQ=";
```
this fixes the build
