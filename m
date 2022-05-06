From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] warp-lang: init at 0.2.0
Date: Fri, 06 May 2022 23:02:01 +0000
Message-ID: <171873.rc867258768@nixpkgs.nixlore.dev>
In-Reply-To: <171873.patch.c3abcbd70c54@nixpkgs.nixlore.dev>
References: <171873@nixpkgs.nixlore.dev> <171873.patch.c3abcbd70c54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171873#discussion_r867258768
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

This doesn't look to be a free license:

> 3.3 Use Limitation. The Work and any derivative works thereof only may be used or intended for use non-commercially. Notwithstanding the foregoing, NVIDIA and its affiliates may use the Work and any derivative works commercially. As used herein, “non-commercially” means for research or evaluation purposes only.

It looks like it can be redistributable, but not sure.
