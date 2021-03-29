From: "s1341" <s1341@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Support aarch64-android using minimal prebuilt components
Date: Mon, 29 Mar 2021 12:19:54 +0000
Message-ID: <117591.rc603245451@nixpkgs.nixlore.dev>
In-Reply-To: <117591.rc601899540@nixpkgs.nixlore.dev>
References: <117591@nixpkgs.nixlore.dev> <117591.rc601899540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117591#discussion_r603245451
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bionic-prebuilt/default.nix b/pkgs/os-specific/linux/bionic-prebuilt/default.nix
> @@ -0,0 +1,137 @@
> [...]
> +      "!defined(BIONIC_IOCTL_NO_SIGNEDNESS_OVERLOAD)" "0"
> +  '';
> +  installPhase= ''
> +    # copy the bionic headers
> +    echo copying libc files
> +    mkdir -p $out/include
> +    cp -vr libc/include/* $out/include
> +    echo copying kernel headers

Done.
