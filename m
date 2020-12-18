From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11_beta: 455.45.01 -> 460.27.04
Date: Fri, 18 Dec 2020 15:41:48 +0000
Message-ID: <107150.rc545917456@nixpkgs.nixlore.dev>
In-Reply-To: <107150.patch.87994fa87b3e@nixpkgs.nixlore.dev>
References: <107150@nixpkgs.nixlore.dev> <107150.patch.87994fa87b3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107150#discussion_r545917456
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
> @@ -30,7 +30,12 @@ rec {
>      else legacy_390;
>  
>    # No active beta right now

Could you remove this comment, since it is not relevant now?
