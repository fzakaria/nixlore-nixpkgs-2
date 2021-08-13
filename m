From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rnp: 0.15.1 -> 0.15.2
Date: Fri, 13 Aug 2021 15:06:59 +0000
Message-ID: <133366.rc688585673@nixpkgs.nixlore.dev>
In-Reply-To: <133366.patch.06a8a45fac04@nixpkgs.nixlore.dev>
References: <133366@nixpkgs.nixlore.dev> <133366.patch.06a8a45fac04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133366#discussion_r688585673
X-GitHub-Login: SuperSandro2000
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

```suggestion
  patches = [ ./cmake_nogit.patch ];
```
