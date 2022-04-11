From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vr-video-player and openvr init
Date: Mon, 11 Apr 2022 23:37:52 +0000
Message-ID: <95627.rc847820832@nixpkgs.nixlore.dev>
In-Reply-To: <95627.patch.ffcc2d4ef3cf@nixpkgs.nixlore.dev>
References: <95627@nixpkgs.nixlore.dev> <95627.patch.ffcc2d4ef3cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95627#discussion_r847820832
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openvr/default.nix b/pkgs/development/libraries/openvr/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    longDescription = ''
> +      OpenVR is an API and runtime that allows access to VR hardware from multiple vendors
> +      without requiring that applications have specific knowledge of the hardware they are
> +      targeting. This repository is an SDK that contains the API and samples. The runtime
> +      is under SteamVR in Tools on Steam.
> +    '';
> +    license = licenses.bsd3;
> +    homepage = "http://steamvr.com";

```suggestion
    homepage = "https://www.steamvr.com/";
```
