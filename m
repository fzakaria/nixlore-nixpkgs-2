From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xe-guest-utilities: 6.2.0 -> 7.30.0
Date: Mon, 19 Dec 2022 15:16:21 +0000
Message-ID: <206286.rc1052329698@nixpkgs.nixlore.dev>
In-Reply-To: <206286.rc1050369798@nixpkgs.nixlore.dev>
References: <206286@nixpkgs.nixlore.dev> <206286.rc1050369798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206286#discussion_r1052329698
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/xe-guest-utilities/default.nix b/pkgs/tools/virtualization/xe-guest-utilities/default.nix
> @@ -1,82 +1,39 @@
> [...]
> +  meta = {
> +    description = "XenServer guest utilities";
> +    homepage = "https://github.com/xenserver/xe-guest-utilities";
> +    license = lib.licenses.bsd2;
> +    maintainers = with lib.maintainers; [ ];
> +    platforms = lib.platforms.linux;
> +  };
> +}

> might be able to change platforms to `unix` as well

ofborg build failed on Darwin, so I changed it back to linux.
