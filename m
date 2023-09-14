From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tailscale-nginx-auth: init at 1.48.2
Date: Thu, 14 Sep 2023 16:22:10 +0000
Message-ID: <255023.rc1326217582@nixpkgs.nixlore.dev>
In-Reply-To: <255023.patch.1f915de20803@nixpkgs.nixlore.dev>
References: <255023@nixpkgs.nixlore.dev> <255023.patch.1f915de20803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255023#discussion_r1326217582
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27576,6 +27576,10 @@ with pkgs;
>      buildGoModule = buildGo121Module;
>    };
>  
> +  tailscale-nginx-auth = callPackage ../by-name/ta/tailscale-nginx-auth/package.nix {

TIL by-name! That's new :) It looks right though
