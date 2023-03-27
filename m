From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qucs-s: 0.0.22 -> 1.0.2
Date: Mon, 27 Mar 2023 13:26:30 +0000
Message-ID: <223378.rc1149236958@nixpkgs.nixlore.dev>
In-Reply-To: <223378.patch.1ad5d99ecf15@nixpkgs.nixlore.dev>
References: <223378@nixpkgs.nixlore.dev> <223378.patch.1ad5d99ecf15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223378#discussion_r1149236958
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/qucs-s/default.nix b/pkgs/applications/science/electronics/qucs-s/default.nix
> @@ -1,27 +1,42 @@
> [...]
> -    sha256 = "0rrq2ddridc09m6fixdmbngn42xmv8cmdf6r8zzn2s98fqib5qd6";
> +    sha256 = "sha256-IdIq/ZY8y/OJ2E51DwhJvcgT+cMAMLozgSuxn8As6ZY=";
>    };
>  
> -  nativeBuildInputs = [ wrapGAppsHook cmake ];
> -  buildInputs = [ flex bison qt4 libX11 gperf adms ] ++ kernels;
> +  nativeBuildInputs = [ wrapQtAppsHook cmake ];
> +  buildInputs = [ flex bison qtbase qttools qtsvg libX11 gperf adms ] ++ kernels;

```suggestion
  buildInputs = [ flex bison qtbase qttools qtsvg qtwayland libX11 gperf adms ] ++ kernels;
```
