From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ocamlPackages.reason-native.qcheck-rely: fix build
Date: Thu, 30 Mar 2023 00:58:51 +0000
Message-ID: <223793.rc1152628454@nixpkgs.nixlore.dev>
In-Reply-To: <223793.rc1152492040@nixpkgs.nixlore.dev>
References: <223793@nixpkgs.nixlore.dev> <223793.rc1152492040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223793#discussion_r1152628454
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/reason-native/default.nix b/pkgs/development/ocaml-modules/reason-native/default.nix
> @@ -1,21 +1,21 @@
> [...]
>              owner = "reasonml";
>              repo = "reason-native";
> -            rev = "aec0ac681be7211b4d092262281689c46deb63e1";
> -            sha256 = "sha256-QoyI50MBY3RJBmM1y90n7oXrLmHe0CQxKojv+7YbegE=";
> +            rev = "a0ddab6ab25237961e32d8732b0a222ec2372d4a";
> +            sha256 = "sha256-s2N5OFTwIbKXcv05gQRaBMCHO1Mj563yhryPeo8jMh8=";
>            };
>            useDune2 = true;

Ok I have done cleanup but ofborg tag this 0 Darwin rebuild. Does it have cached the very old version of that package build ?
