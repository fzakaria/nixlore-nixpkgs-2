From: "ifurther" <ifurther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvme-cli: 2.1 -> 2.2.1 and libnvme: 1.1 -> 1.2
Date: Sat, 29 Oct 2022 15:52:09 +0000
Message-ID: <198471.rc1008721375@nixpkgs.nixlore.dev>
In-Reply-To: <198471.rc1008712884@nixpkgs.nixlore.dev>
References: <198471@nixpkgs.nixlore.dev> <198471.rc1008712884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198471#discussion_r1008721375
X-GitHub-Login: ifurther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvme-cli/default.nix b/pkgs/os-specific/linux/nvme-cli/default.nix
> @@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
>      owner = "linux-nvme";
>      repo = "nvme-cli";
>      rev = "v${version}";
> -    hash = "sha256-15mmyrhh0mc9symm57nrw9gbl2fwif1jd9pan708f9n3wq09l36p=";
> +    sha256 = "sha256-15mmyrhh0mc9symm57nrw9gbl2fwif1jd9pan708f9n3wq09l36p=";

I rollback it.
