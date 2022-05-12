From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nvidia-open: init at 515.43.04
Date: Thu, 12 May 2022 18:45:43 +0000
Message-ID: <172660.rc871703560@nixpkgs.nixlore.dev>
In-Reply-To: <172660.patch.6959d265b8c9@nixpkgs.nixlore.dev>
References: <172660@nixpkgs.nixlore.dev> <172660.patch.6959d265b8c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172660#discussion_r871703560
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
> @@ -346,6 +346,8 @@ in {
>      nvidia_x11_vulkan_beta = nvidiaPackages.vulkan_beta;
>      nvidia_x11             = nvidiaPackages.stable;
>  
> +    nvidia_x11_beta_open   = nvidiaPackages.beta.open;

A comment on why it's there and that its contents are not a replacement for `nvidia_x11`, but just the `.ko` files
