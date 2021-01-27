From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vkBasalt: init at 0.3.2.4
Date: Wed, 27 Jan 2021 18:02:05 +0000
Message-ID: <110904.rc565520481@nixpkgs.nixlore.dev>
In-Reply-To: <110904.rc565422829@nixpkgs.nixlore.dev>
References: <110904@nixpkgs.nixlore.dev> <110904.rc565422829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110904#discussion_r565520481
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/vkBasalt/default.nix b/pkgs/tools/graphics/vkBasalt/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +, glslang
> +, meson
> +, ninja
> +, pkg-config
> +, libX11
> +, spirv-headers
> +, vulkan-headers
> +, vkBasalt32 ? null

Thanks, I was handling vkBasalt32 differently in my NUR repo, and it required this, but it's not necessary here.
