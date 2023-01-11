From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deterministic-uname: init
Date: Wed, 11 Jan 2023 22:19:20 +0000
Message-ID: <210102.rc1067511005@nixpkgs.nixlore.dev>
In-Reply-To: <210102.rc1066396657@nixpkgs.nixlore.dev>
References: <210102@nixpkgs.nixlore.dev> <210102.rc1066396657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210102#discussion_r1067511005
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fake-uname/fake-uname.sh b/pkgs/build-support/fake-uname/fake-uname.sh
> @@ -0,0 +1,175 @@
> [...]
> +HARDWARE_PLATFORM_VAL=unknown
> +OPERATING_SYSTEM_VAL=GNU/Linux
> +
> +
> +if [[ "$version" = "1" ]]; then
> +    # in case some script greps for GNU coreutils.
> +    echo "uname (GNU coreutils) 9.1"
> +    echo "NixOS fake-uname"

It's `Nixpkgs` btw
