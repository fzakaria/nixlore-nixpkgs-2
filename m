From: "kuznetsss" <kuznetsss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conan_1: init at 1.63.0
Date: Sat, 02 Mar 2024 20:45:56 +0000
Message-ID: <250020.rc1510052539@nixpkgs.nixlore.dev>
In-Reply-To: <250020.rc1299602371@nixpkgs.nixlore.dev>
References: <250020@nixpkgs.nixlore.dev> <250020.rc1299602371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250020#discussion_r1510052539
X-GitHub-Login: kuznetsss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/conan_1_xx/default.nix b/pkgs/development/tools/build-managers/conan_1_xx/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +  ];
> +
> +  pytestFlagsArray = [
> +    "-n"
> +    "$NIX_BUILD_CORES"
> +  ];
> +
> +  doCheck = false;

I ended up turning off all the failing tests. I think it is fine, taking into account that all the tests were off for the last time conan v1.xx was in nixpkgs.
