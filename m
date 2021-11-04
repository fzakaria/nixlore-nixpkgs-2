From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_17: enable on x86_64-darwin
Date: Thu, 04 Nov 2021 22:01:23 +0000
Message-ID: <144644.rc743233735@nixpkgs.nixlore.dev>
In-Reply-To: <144644.rc743231725@nixpkgs.nixlore.dev>
References: <144644@nixpkgs.nixlore.dev> <144644.rc743231725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144644#discussion_r743233735
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20246,9 +20246,7 @@ with pkgs;
>      go = buildPackages.go_1_16;
>    };
>    # go_1_17 has go module changes which may not be portable
> -  # across different go versions and/or platforms,
> -  # it also requires >=10.13 stdenv on darwin which
> -  # is not currently available for x86_64-darwin
> +  # across different go versions and/or platforms

Good idea. I don't think there is an issue for this, but I think this comment sums up the issue: https://github.com/NixOS/nixpkgs/pull/127519#issuecomment-864726365

Sound good?
