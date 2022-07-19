From: "keksbg" <keksbg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwarfs: init at 0.6.1
Date: Tue, 19 Jul 2022 08:01:59 +0000
Message-ID: <181723.rc924185630@nixpkgs.nixlore.dev>
In-Reply-To: <181723.rc923996271@nixpkgs.nixlore.dev>
References: <181723@nixpkgs.nixlore.dev> <181723.rc923996271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181723#discussion_r924185630
X-GitHub-Login: keksbg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/dwarfs/default.nix b/pkgs/tools/filesystems/dwarfs/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +  cmakeFlags = [
> +    "-DPREFER_SYSTEM_ZSTD=ON"
> +    "-DPREFER_SYSTEM_XXHASH=ON"
> +  ];
> +
> +  nativeBuildInputs = [
> +    bison
> +    boost.dev

I'm somewhat of a newbie when it comes to Nix, so I wasn't entirely sure how to approach the dependencies. Having looked over the nixpkgs manual again I think understand how it should be done now. Please review and let me know if it's fine.
