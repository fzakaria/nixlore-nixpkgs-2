From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `mpy-utils`: Init at 0.1.13
Date: Wed, 15 Feb 2023 11:16:15 +0000
Message-ID: <213165.rc1106992293@nixpkgs.nixlore.dev>
In-Reply-To: <213165.patch.7cf9c5dde583@nixpkgs.nixlore.dev>
References: <213165@nixpkgs.nixlore.dev> <213165.patch.7cf9c5dde583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213165#discussion_r1106992293
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mpy-utils/default.nix b/pkgs/tools/misc/mpy-utils/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  propagatedBuildInputs = [ fusepy pyserial ];
> +
> +  meta = with lib; {
> +    description = "MicroPython development utility programs";
> +    homepage = "https://github.com/nickzoic/mpy-utils";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ aciceri ];
> +    badPlatforms = [ "aarch64-darwin" "x86_64-darwin" ];

Looks like it's supposed to work on darwin, so use `broken` instead
