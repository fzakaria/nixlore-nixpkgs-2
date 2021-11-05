From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bloop: 1.4.9 -> 1.4.11
Date: Fri, 05 Nov 2021 09:44:56 +0000
Message-ID: <144673.rc743515946@nixpkgs.nixlore.dev>
In-Reply-To: <144673.patch.e6902ae93dbb@nixpkgs.nixlore.dev>
References: <144673@nixpkgs.nixlore.dev> <144673.patch.e6902ae93dbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144673#discussion_r743515946
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bloop/default.nix b/pkgs/development/tools/build-managers/bloop/default.nix
> @@ -10,34 +10,34 @@
> [...]
>  
>      platform = if stdenv.isLinux && stdenv.isx86_64 then "x86_64-pc-linux"
> -               else if stdenv.isDarwin && stdenv.isx86_64 then "x86_64-apple-darwin"
> -               else throw "unsupported platform";
> +    else if stdenv.isDarwin && stdenv.isx86_64 then "x86_64-apple-darwin"
> +    else throw "unsupported platform";
>  
>      phases = [ "installPhase" ];

```suggestion
```
Overwriting phases in packages is strictly forbidden.
