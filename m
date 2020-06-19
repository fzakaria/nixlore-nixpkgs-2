From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuptime: 4.1.0 -> 5.0.0
Date: Fri, 19 Jun 2020 22:05:39 +0000
Message-ID: <89235.rc443060409@nixpkgs.nixlore.dev>
In-Reply-To: <89235.patch.73a90b015433@nixpkgs.nixlore.dev>
References: <89235@nixpkgs.nixlore.dev> <89235.patch.73a90b015433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89235#discussion_r443060409
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/tuptime.nix b/nixos/modules/services/monitoring/tuptime.nix
> @@ -32,7 +32,7 @@ in {
>  
>      environment.systemPackages = [ pkgs.tuptime ];
>  
> -    users.users.tuptime.description = "tuptime database owner";
> +    users.users._tuptime.description = "tuptime database owner";

Why the underscore?
