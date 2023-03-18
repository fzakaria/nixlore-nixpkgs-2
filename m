From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cctag: init at 1.0.3
Date: Sat, 18 Mar 2023 14:35:19 +0000
Message-ID: <216402.rc1141028129@nixpkgs.nixlore.dev>
In-Reply-To: <216402.patch.3bc6ed6e7090@nixpkgs.nixlore.dev>
References: <216402@nixpkgs.nixlore.dev> <216402.patch.3bc6ed6e7090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216402#discussion_r1141028129
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cctag/default.nix b/pkgs/development/libraries/cctag/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    opencv
> +  ];
> +
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    description = "Detection of CCTag markers made up of concentric circles";
> +    homepage = "https://cctag.readthedocs.io";

```suggestion
    homepage = "https://cctag.readthedocs.io";
    downloagPage = "https://github.com/alicevision/CCTag";
```
