From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conan_1: init at 1.63.0
Date: Sun, 03 Mar 2024 20:08:34 +0000
Message-ID: <250020.rc1510381150@nixpkgs.nixlore.dev>
In-Reply-To: <250020.patch.d9927855d84c@nixpkgs.nixlore.dev>
References: <250020@nixpkgs.nixlore.dev> <250020.patch.d9927855d84c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250020#discussion_r1510381150
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/conan_1/package.nix b/pkgs/by-name/co/conan_1/package.nix
> @@ -0,0 +1,198 @@
> [...]
> +    # Incompatible with darwin.xattr and xcbuild from nixpkgs
> +    "test_dot_files"
> +    "test_xcrun"
> +    "test_xcrun_in_required_by_tool_requires"
> +    "test_xcrun_in_tool_requires"
> +  ];
> +
> +  disabledTestPaths = [

This list seems to contain basically all tests?
