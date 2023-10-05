From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add pkg/moon-phases
Date: Thu, 05 Oct 2023 07:49:38 +0000
Message-ID: <259030.rc1346959027@nixpkgs.nixlore.dev>
In-Reply-To: <259030.patch.f30c6636932e@nixpkgs.nixlore.dev>
References: <259030@nixpkgs.nixlore.dev> <259030.patch.f30c6636932e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259030#discussion_r1346959027
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -30,6 +30,13 @@ in mkLicense lset) ({
>      fullName = "Abstyles License";
>    };
>  
> +  acsl14 = {
> +    fullName = "Anti-Capitalist Software License v1.4";
> +    url = "https://anticapitalist.software/";
> +    free = false;
> +    redistributable = true;

I don't think this license is redistributable — it doesn't make any distinction between use and distribution in its conditions, so if you're not allowed to use it, you're also not allowed to redistribute it.
