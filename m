From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuptime: 4.1.0 -> 5.0.0
Date: Fri, 19 Jun 2020 22:15:43 +0000
Message-ID: <89235.rc443062802@nixpkgs.nixlore.dev>
In-Reply-To: <89235.rc443060409@nixpkgs.nixlore.dev>
References: <89235@nixpkgs.nixlore.dev> <89235.rc443060409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89235#discussion_r443062802
X-GitHub-Login: evils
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

upstream changed to this, i don't know why but thought matching that change was best
