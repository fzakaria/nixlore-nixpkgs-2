From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] figma-linux: init at 0.10.0
Date: Fri, 04 Nov 2022 18:30:45 +0000
Message-ID: <199546.rc1014341153@nixpkgs.nixlore.dev>
In-Reply-To: <199546.patch.a25c3c56e74f@nixpkgs.nixlore.dev>
References: <199546@nixpkgs.nixlore.dev> <199546.patch.a25c3c56e74f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199546#discussion_r1014341153
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -482,6 +482,8 @@ with pkgs;
>  
>    expressvpn = callPackage ../applications/networking/expressvpn { };
>  
> +  figma = callPackage ../applications/graphics/figma {};

It seems like upstream prefers the name `figma-linux` and most Linux packages they mention in their README uses this. That's why I would stick to it as well.

```suggestion
  figma-linux = callPackage ../applications/graphics/figma-linux {};
```
