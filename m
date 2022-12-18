From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-cts: init at 1.3.4.1
Date: Sun, 18 Dec 2022 14:11:38 +0000
Message-ID: <202854.rc1051610366@nixpkgs.nixlore.dev>
In-Reply-To: <202854.patch.0b7ec912c93e@nixpkgs.nixlore.dev>
References: <202854@nixpkgs.nixlore.dev> <202854.patch.0b7ec912c93e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202854#discussion_r1051610366
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/vulkan-cts/default.nix b/pkgs/tools/graphics/vulkan-cts/default.nix
> @@ -0,0 +1,143 @@
> [...]
> +    hash = "sha256-t1UMJnYONWOtOxc9zUgxr901QFNvqkgurjpFA8UzhYc=";
> +  };
> +  vulkan-docs = fetchFromGitHub {
> +    owner = "KhronosGroup";
> +    repo = "Vulkan-Docs";
> +    rev = "135da3a538263ef0d194cab25e2bb091119bdc42";
> +    hash = "sha256-VZ8JxIuOEG7IjsVcsJOcC+EQeZbd16/+czLcO9t7dY4=";
> +  };

At least a few of those dependencies are already packaged in `nixpkgs`. Why not use them?
