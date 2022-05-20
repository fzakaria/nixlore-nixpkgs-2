From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-pine64: init
Date: Fri, 20 May 2022 23:30:49 +0000
Message-ID: <173819.rc878595177@nixpkgs.nixlore.dev>
In-Reply-To: <173819.patch.ce36e29967de@nixpkgs.nixlore.dev>
References: <173819@nixpkgs.nixlore.dev> <173819.patch.ce36e29967de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173819#discussion_r878595177
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-pine64.nix b/pkgs/os-specific/linux/kernel/linux-pine64.nix
> @@ -0,0 +1,30 @@
> [...]
> +    rev = "cbaae8db31215ed315a8e3f66a075c278a5777ea";
> +    hash = "sha256-w+7MMdGpKs5YpCN6uOCaP0F0GxdiDPiECIm7LLPurGA=";
> +  };
> +
> +  defconfig = "defconfig";
> +
> +  structuredExtraConfig = with lib.kernel; {
> +    # Compilation error.

IIRC, this is not needed. I'll check.
