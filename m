From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ardour: 6.9 -> 7.1
Date: Tue, 18 Oct 2022 22:52:17 +0000
Message-ID: <196290.rc998779977@nixpkgs.nixlore.dev>
In-Reply-To: <196290.patch.270641fe05e3@nixpkgs.nixlore.dev>
References: <196290@nixpkgs.nixlore.dev> <196290.patch.270641fe05e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196290#discussion_r998779977
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26939,7 +26939,9 @@ with pkgs;
>  
>    aqemu = libsForQt5.callPackage ../applications/virtualization/aqemu { };
>  
> -  ardour = callPackage ../applications/audio/ardour { };
> +  ardour6 = callPackage ../applications/audio/ardour/ardour6.nix { };
> +  ardour7 = callPackage ../applications/audio/ardour { };
> +  ardour = ardour7;

```suggestion
  ardour = callPackage ../applications/audio/ardour { };
```
