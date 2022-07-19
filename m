From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwarfs: init at 0.6.1
Date: Tue, 19 Jul 2022 02:05:59 +0000
Message-ID: <181723.rc923995554@nixpkgs.nixlore.dev>
In-Reply-To: <181723.patch.73570ddb89ad@nixpkgs.nixlore.dev>
References: <181723@nixpkgs.nixlore.dev> <181723.patch.73570ddb89ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181723#discussion_r923995554
X-GitHub-Login: tpwrules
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

All the source files I checked include the text `or (at your option) any later version` which would suggest this is `gpl3Plus`. Did you see something different?
