From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] libimobiledevice and friends: upgrade and cleanup
Date: Fri, 03 Jun 2022 15:08:51 +0000
Message-ID: <174072.rc889034382@nixpkgs.nixlore.dev>
In-Reply-To: <174072.patch.f758d33d2740@nixpkgs.nixlore.dev>
References: <174072@nixpkgs.nixlore.dev> <174072.patch.f758d33d2740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174072#discussion_r889034382
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libimobiledevice-glue/default.nix b/pkgs/development/libraries/libimobiledevice-glue/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    libplist
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/libimobiledevice/libimobiledevice-glue";
> +    description = "Library with common code used by the libraries and tools around the libimobiledevice project.";
> +    license = licenses.lgpl21Plus;
> +    platforms = platforms.linux ++ platforms.darwin;

```suggestion
    platforms = platforms.unix;
```
