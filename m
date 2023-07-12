From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulumiPackages.pulumi-language-{go,nodejs}: fix build
Date: Wed, 12 Jul 2023 14:42:06 +0000
Message-ID: <239917.rc1261285941@nixpkgs.nixlore.dev>
In-Reply-To: <239917.patch.8f519f4c985c@nixpkgs.nixlore.dev>
References: <239917@nixpkgs.nixlore.dev> <239917.patch.8f519f4c985c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239917#discussion_r1261285941
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pulumi-packages/pulumi-language-nodejs.nix b/pkgs/tools/admin/pulumi-packages/pulumi-language-nodejs.nix
> @@ -25,9 +20,4 @@ buildGoModule rec {
> [...]
>      nodejs
>    ];
> -
> -  postInstall = ''
> -    cp nodejs/dist/pulumi-resource-pulumi-nodejs $out/bin
> -    cp nodejs/dist/pulumi-analyzer-policy $out/bin
> -  '';
>  }

meta is missing here, right?
