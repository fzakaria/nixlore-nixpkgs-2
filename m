From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-x11.vulkan_beta: init at 450.56.11
Date: Fri, 18 Sep 2020 12:21:45 +0000
Message-ID: <97882.rc490911155@nixpkgs.nixlore.dev>
In-Reply-To: <97882.rc490332143@nixpkgs.nixlore.dev>
References: <97882@nixpkgs.nixlore.dev> <97882.rc490332143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97882#discussion_r490911155
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
> @@ -1,8 +1,11 @@
>  { version
> +, url ? null
>  , sha256_32bit ? null
>  , sha256_64bit
>  , settingsSha256
> +, settingsVersion ? null

good idea! done (args is still required for `args.url or ...`)
