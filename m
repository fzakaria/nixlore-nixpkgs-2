From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libnvme: fix cross compiling
Date: Tue, 22 Nov 2022 20:42:12 +0000
Message-ID: <202069.rc1029800748@nixpkgs.nixlore.dev>
In-Reply-To: <202069.patch.1e91f3feee90@nixpkgs.nixlore.dev>
References: <202069@nixpkgs.nixlore.dev> <202069.patch.1e91f3feee90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202069#discussion_r1029800748
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvme-cli/default.nix b/pkgs/os-specific/linux/nvme-cli/default.nix
> @@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
>      meson
>      ninja
>      pkg-config
> -    python3.pkgs.nose2
> +    python3Packages.pkgs.nose2

```suggestion
    python3Packages.nose2
```
