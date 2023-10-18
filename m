From: "heywoodlh" <heywoodlh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetporch init at unstable-2023-10-16
Date: Wed, 18 Oct 2023 15:37:07 +0000
Message-ID: <258879.rc1364099036@nixpkgs.nixlore.dev>
In-Reply-To: <258879.rc1363733749@nixpkgs.nixlore.dev>
References: <258879@nixpkgs.nixlore.dev> <258879.rc1363733749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258879#discussion_r1364099036
X-GitHub-Login: heywoodlh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/jetporch/default.nix b/pkgs/tools/admin/jetporch/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  cargoHash = "sha256-sdMYj3gtgwp7PftpmClWY8AGbVctOgicbw2s8E1PMiA=";
> +
> +  meta = with lib; {
> +    homepage = "https://www.jetporch.com";
> +    description = "Jet is a general-purpose, community-driven IT automation platform for configuration, deployment, orchestration, patching, and arbitrary task execution workflows";
> +    sourceProvenance = with sourceTypes; [ fromSource ];
> +    license = with licenses; [ gpl3 ];

Fixed in a3b2dcbaa5c0028f086b72dc1d651f28a3c28841
