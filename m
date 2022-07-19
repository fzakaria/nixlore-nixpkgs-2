From: "keksbg" <keksbg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwarfs: init at 0.6.1
Date: Tue, 19 Jul 2022 08:01:00 +0000
Message-ID: <181723.rc924184718@nixpkgs.nixlore.dev>
In-Reply-To: <181723.rc923995554@nixpkgs.nixlore.dev>
References: <181723@nixpkgs.nixlore.dev> <181723.rc923995554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181723#discussion_r924184718
X-GitHub-Login: keksbg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/dwarfs/default.nix b/pkgs/tools/filesystems/dwarfs/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +    xz
> +    zstd
> + ];
> +
> +  meta = with lib; {
> +    description = "A fast high compression read-only file system";
> +    homepage = "https://github.com/mhx/dwarfs";
> +    license = licenses.gpl3Only;

I actually hadn't looked at the headers in any of the source files, only having looked at the license. Thanks for catching that.
