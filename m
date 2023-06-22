From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flite: add audiobackend option
Date: Thu, 22 Jun 2023 13:32:50 +0000
Message-ID: <239194.rc1238537156@nixpkgs.nixlore.dev>
In-Reply-To: <239194.r1493201358@nixpkgs.nixlore.dev>
References: <239194@nixpkgs.nixlore.dev> <239194.r1493201358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239194#discussion_r1238537156
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20598,6 +20598,8 @@ with pkgs;
>  
>    flite = callPackage ../development/libraries/flite { };
>  
> +  flite-pulse = callPackage ../development/libraries/flite { audioBackend = "pulseaudio"; };
> +

```suggestion
```
