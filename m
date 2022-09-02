From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] potreeconverter: init at unstable-2022-08-04
Date: Fri, 02 Sep 2022 10:27:15 +0000
Message-ID: <189305.rc961533674@nixpkgs.nixlore.dev>
In-Reply-To: <189305.patch.10429e4328f9@nixpkgs.nixlore.dev>
References: <189305@nixpkgs.nixlore.dev> <189305.patch.10429e4328f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189305#discussion_r961533674
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/potreeconverter/default.nix b/pkgs/applications/graphics/potreeconverter/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Create multi res point cloud to use with potree";
> +    homepage = "https://github.com/potree/PotreeConverter";
> +    license = licenses.bsd2;
> +    maintainers = with maintainers; [ matthewcroughan ];
> +    platforms = with platforms.linux;

```suggestion
    platforms = with platforms; linux;
```

```suggestion
    platforms = platforms.linux;
```
