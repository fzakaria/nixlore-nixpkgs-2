From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gerbera: revert fmt to supported version
Date: Wed, 09 Dec 2020 00:52:25 +0000
Message-ID: <106387.rc538920766@nixpkgs.nixlore.dev>
In-Reply-To: <106387.patch.7cfe87b8319b@nixpkgs.nixlore.dev>
References: <106387@nixpkgs.nixlore.dev> <106387.patch.7cfe87b8319b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106387#discussion_r538920766
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12849,7 +12849,7 @@ in
>  
>    flyway = callPackage ../development/tools/flyway { };
>  
> -  inherit (callPackages ../development/libraries/fmt { }) fmt_7;
> +  inherit (callPackages ../development/libraries/fmt { }) fmt_7 fmt_7_0_1;

```suggestion
  inherit (callPackages ../development/libraries/fmt { }) fmt_7 fmt_7_0
```
