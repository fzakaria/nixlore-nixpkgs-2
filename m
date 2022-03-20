From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [21.11] update-pkg: Adds alloy 6
Date: Sun, 20 Mar 2022 10:59:40 +0000
Message-ID: <164950.rc830597960@nixpkgs.nixlore.dev>
In-Reply-To: <164950.patch.6083952222b3@nixpkgs.nixlore.dev>
References: <164950@nixpkgs.nixlore.dev> <164950.patch.6083952222b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164950#discussion_r830597960
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/alloy/default.nix b/pkgs/development/tools/alloy/default.nix
> @@ -67,6 +67,15 @@ in rec {
> [...]
> +    src = fetchurl {
> +      sha256 = "rA7mNxcu0DWkykMyfV4JwFmQqg0HOIcwjjD4jCRxNww=";
> +      url = "https://github.com/AlloyTools/org.alloytools.alloy/releases/download/v${version}/org.alloytools.alloy.dist.jar";
> +    };
> +  };
>  
> -  alloy = alloy5;
> +  alloy = alloy6;

I think changing the default version is not a good idea for 21.11, please revert this change.
(nixos-unstable is also still using alloy5 as default)
