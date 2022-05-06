From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] warp-lang: init at 0.2.0
Date: Fri, 06 May 2022 23:02:47 +0000
Message-ID: <171873.rc867258947@nixpkgs.nixlore.dev>
In-Reply-To: <171873.rc867258768@nixpkgs.nixlore.dev>
References: <171873@nixpkgs.nixlore.dev> <171873.rc867258768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171873#discussion_r867258947
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -653,6 +653,11 @@ in mkLicense lset) ({
>      fullName = "Non-Profit Open Software License 3.0";
>    };
>  
> +  nvidia-warp = {
> +    fullName = "NVIDIA Source Code License for Warp";
> +    url = "https://github.com/NVIDIA/warp/blob/main/LICENSE.md";

Maybe it would be better to not introduce a new license at all and just use either `licenses.unfree` or `licenses.unfreeRedistributable` instead.
