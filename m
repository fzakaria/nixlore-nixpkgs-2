From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.future: 0.18.2 -> 0.18.3
Date: Thu, 19 Jan 2023 10:42:10 +0000
Message-ID: <210072.rc1081086498@nixpkgs.nixlore.dev>
In-Reply-To: <210072.patch.57b9fc2699b0@nixpkgs.nixlore.dev>
References: <210072@nixpkgs.nixlore.dev> <210072.patch.57b9fc2699b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210072#discussion_r1081086498
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/future/default.nix b/pkgs/development/python-modules/future/default.nix
> @@ -5,16 +5,27 @@
> [...]
>  
> +  pythonImportsCheck = [
> +    "future.builtins"
> +    "future.moves"
> +    "future.standard_library"
> +    "past.builtins"
> +    "past.translation"
> +  ];

Thanks for digging up several imports!
