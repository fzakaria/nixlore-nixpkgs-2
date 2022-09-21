From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gvisor: 20220905.0 -> 20220919.0
Date: Wed, 21 Sep 2022 06:05:58 +0000
Message-ID: <192188.rc976068078@nixpkgs.nixlore.dev>
In-Reply-To: <192188.patch.072174d1b90f@nixpkgs.nixlore.dev>
References: <192188@nixpkgs.nixlore.dev> <192188.patch.072174d1b90f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192188#discussion_r976068078
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/gvisor/default.nix b/pkgs/applications/virtualization/gvisor/default.nix
> @@ -9,19 +9,26 @@
>  
>  buildGoModule rec {
>    pname = "gvisor";
> -  version = "20220905.0";
> +  version = "20220919.0";
> +
> +  # gvisor provides a synthetic go branch (https://github.com/google/gvisor/tree/go)

I'm assuming that only `Merge release-** (automated)` commits should be used? I'd add that here as well.
