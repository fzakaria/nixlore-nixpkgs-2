From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jiri: init at unstable-2022-07-26
Date: Fri, 06 Aug 2021 07:35:37 +0000
Message-ID: <132847.rc684016169@nixpkgs.nixlore.dev>
In-Reply-To: <132847.patch.80348f61b1de@nixpkgs.nixlore.dev>
References: <132847@nixpkgs.nixlore.dev> <132847.patch.80348f61b1de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132847#discussion_r684016169
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/jiri/default.nix b/pkgs/applications/version-management/jiri/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +    autoPatchelfHook
> +    unzip
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out
> +    cp -R * $out/
> +    chmod +x $out/jiri

```suggestion
    chmod +x $out/jiri
```
Binaries should be under /bin, not /.
