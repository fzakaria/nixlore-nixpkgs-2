From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openai: 0.25.0 -> 0.26.1
Date: Tue, 10 Jan 2023 17:54:58 +0000
Message-ID: <209934.rc1066111762@nixpkgs.nixlore.dev>
In-Reply-To: <209934.rc1065932999@nixpkgs.nixlore.dev>
References: <209934@nixpkgs.nixlore.dev> <209934.rc1065932999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209934#discussion_r1066111762
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai/default.nix b/pkgs/development/python-modules/openai/default.nix
> @@ -18,9 +20,18 @@
> [...]
>  
> +let
> +  datalib = [
> +    numpy
> +    openpyxl
> +    pandas
> +    pandas-stubs
> +  ];

Alrighty. (I thought it was best practice not to use `rec` if it was possible to do so without too much trouble.)
