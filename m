From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] vulkan: 1.2.176 -> 1.2.182
Date: Sat, 24 Jul 2021 12:38:57 +0000
Message-ID: <131299.rc675994507@nixpkgs.nixlore.dev>
In-Reply-To: <131299.patch.51b73b63202a@nixpkgs.nixlore.dev>
References: <131299@nixpkgs.nixlore.dev> <131299.patch.51b73b63202a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131299#discussion_r675994507
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/vulkan-tools/default.nix b/pkgs/tools/graphics/vulkan-tools/default.nix
> @@ -1,20 +1,23 @@
> [...]
> -    owner = "KhronosGroup";
> -    repo = "Vulkan-Tools";
> -    rev = "sdk-${version}";
> -    sha256 = "088vqh956zma3p1qc3p6rsygf5s395b6cv8b1x0whp2a0a1y81xz";
> -  };
> +  # It's not strictly necessary to have matching versions here, however
> +  # since we're using the SDK version we may as well be consistent with
> +  # the rest of nixpkgs.

:+1:
