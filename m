From: "ribose-jeffreylau" <ribose-jeffreylau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rnp: 0.15.1 -> 0.15.2
Date: Fri, 13 Aug 2021 16:01:35 +0000
Message-ID: <133366.rc688622147@nixpkgs.nixlore.dev>
In-Reply-To: <133366.rc688585673@nixpkgs.nixlore.dev>
References: <133366@nixpkgs.nixlore.dev> <133366.rc688585673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133366#discussion_r688622147
X-GitHub-Login: ribose-jeffreylau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/rnp/default.nix b/pkgs/tools/security/rnp/default.nix
> @@ -15,15 +15,17 @@
> [...]
>      owner = "rnpgp";
>      repo = "rnp";
>      rev = "v${version}";
> -    sha256 = "1l7y99rcss5w24lil6nqwr0dzh2jvq0qxmdvq7j5yx3fdssd5xsv";
> +    sha256 = "1jph69nsz245fbv04nalh1qmhniyh88sacsf3nxv1vxm190314i9";
>    };
>  
> +  patches = [./cmake_nogit.patch];

@SuperSandro2000 Done, thanks!
