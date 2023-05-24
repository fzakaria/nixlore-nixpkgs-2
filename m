From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onmetal-image: unstable-2022-09-28 -> 0.1.1
Date: Wed, 24 May 2023 08:59:51 +0000
Message-ID: <233722.rc1203737452@nixpkgs.nixlore.dev>
In-Reply-To: <233722.patch.2e824d9b9679@nixpkgs.nixlore.dev>
References: <233722@nixpkgs.nixlore.dev> <233722.patch.2e824d9b9679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233722#discussion_r1203737452
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/onmetal-image/default.nix b/pkgs/tools/virtualization/onmetal-image/default.nix
> @@ -6,30 +6,28 @@
> [...]
>  
>    nativeBuildInputs = [
>      installShellFiles
>    ];
>  
>    postInstall = ''
> -    mv $out/bin/cmd $out/bin/onmetal-image
> +     mv $out/bin/cmd $out/bin/onmetal-image

Is this 3 spaces indentation?
