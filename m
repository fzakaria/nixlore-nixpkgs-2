From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrow-cpp_4: init at 4.0.1
Date: Thu, 28 Oct 2021 20:38:57 +0000
Message-ID: <137707.rc738759007@nixpkgs.nixlore.dev>
In-Reply-To: <137707.rc737782781@nixpkgs.nixlore.dev>
References: <137707@nixpkgs.nixlore.dev> <137707.rc737782781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137707#discussion_r738759007
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrow-cpp/generic.nix b/pkgs/development/libraries/arrow-cpp/generic.nix
> @@ -0,0 +1,157 @@
> [...]
> +
> +  doInstallCheck = true;
> +  ARROW_TEST_DATA =
> +    if doInstallCheck then "${arrow-testing}/data" else null;
> +  PARQUET_TEST_DATA =
> +    if doInstallCheck then "${parquet-testing}/data" else null;
> +  GTEST_FILTER =
> +    if doInstallCheck then

This was how it was implemented in the original derivation. So I haven't altered this aspect at all.
