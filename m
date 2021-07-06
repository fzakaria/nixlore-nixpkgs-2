From: "j-brn" <j-brn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kvmfr: init at $looking-glass-client.version
Date: Tue, 06 Jul 2021 17:02:52 +0000
Message-ID: <129460.rc664732358@nixpkgs.nixlore.dev>
In-Reply-To: <129460.rc664717274@nixpkgs.nixlore.dev>
References: <129460@nixpkgs.nixlore.dev> <129460.rc664717274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129460#discussion_r664732358
X-GitHub-Login: j-brn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kvmfr/default.nix b/pkgs/os-specific/linux/kvmfr/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  meta = with lib; {
> +    description = ''
> +      This kernel module implements a basic interface to the IVSHMEM device for LookingGlass when using LookingGlass in VM->VM mode
> +      Additionally, in VM->host mode, it can be used to generate a shared memory device on the host machine that supports dmabuf
> +    '';
> +    homepage = "https://github.com/gnif/LookingGlass";
> +    license = licenses.gpl2Only;

Good catch! `licenses.gpl2Plus` is the correct version.
