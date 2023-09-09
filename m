From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vcpkg: init at 2023.10.19
Date: Sat, 09 Sep 2023 09:37:57 +0000
Message-ID: <251465.rc1320526812@nixpkgs.nixlore.dev>
In-Reply-To: <251465.rc1306198946@nixpkgs.nixlore.dev>
References: <251465@nixpkgs.nixlore.dev> <251465.rc1306198946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251465#discussion_r1320526812
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fmt/default.nix b/pkgs/development/libraries/fmt/default.nix
> @@ -66,6 +66,11 @@ in
>      sha256 = "sha256-rP6ymyRc7LnKxUXwPpzhHOQvpJkpnRFOt2ctvUNlYI0=";
>    };
>  
> +  fmt_10_0 = generic {
> +    version = "10.0.0";
> +    sha256 = "sha256-sVY2TVPS/Zx32p5XIYR6ghqN4kOZexzH7Cr+y8sZXK8=";
> +  };
> +

I see that pr got merged. :)
