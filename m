From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/plasma5: add a few extra things by default
Date: Mon, 13 Jun 2022 11:48:52 +0000
Message-ID: <175738.rc895627155@nixpkgs.nixlore.dev>
In-Reply-To: <175738.patch.5e84f7899e53@nixpkgs.nixlore.dev>
References: <175738@nixpkgs.nixlore.dev> <175738.patch.5e84f7899e53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175738#discussion_r895627155
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
> @@ -344,6 +344,8 @@ in
>  
>            qtvirtualkeyboard
>  
> +          (lib.getBin qttools) # Expose qdbus in PATH

If #177389 gets merged, this should be an optional package.
