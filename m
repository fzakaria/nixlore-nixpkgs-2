From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_zen: 5.8.13 -> 5.9.3
Date: Sat, 24 Oct 2020 13:35:40 +0000
Message-ID: <100645.rc511455997@nixpkgs.nixlore.dev>
In-Reply-To: <100645.patch.c633a2e8fb85@nixpkgs.nixlore.dev>
References: <100645@nixpkgs.nixlore.dev> <100645.patch.c633a2e8fb85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100645#discussion_r511455997
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-zen.nix b/pkgs/os-specific/linux/kernel/linux-zen.nix
> @@ -12,12 +12,12 @@ buildLinux (args // {
> [...]
> +    sha256 = "1vn7rag28z6syl5xx0k69m2wl2k2y1ax622sb4g062f5sdpp5wd8";
>    };
>  
>    extraMeta = {
> -    branch = "5.8/master";
> -    maintainers = with stdenv.lib.maintainers; [ atemu ];
> +    branch = "5.9/master";
> +    maintainers = with stdenv.lib.maintainers; [ atemu andresilva ];

Nit: Should probably be done in a separate commit
