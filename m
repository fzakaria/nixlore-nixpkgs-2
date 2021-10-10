From: "jdreaver" <jdreaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prowlarr: init at 0.1.1.978
Date: Sun, 10 Oct 2021 16:11:03 +0000
Message-ID: <136039.rc725661912@nixpkgs.nixlore.dev>
In-Reply-To: <136039.rc722317458@nixpkgs.nixlore.dev>
References: <136039@nixpkgs.nixlore.dev> <136039.rc722317458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136039#discussion_r725661912
X-GitHub-Login: jdreaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/prowlarr.nix b/nixos/modules/services/misc/prowlarr.nix
> @@ -0,0 +1,73 @@
> [...]
> +      description = "Prowlarr";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      serviceConfig = {
> +        Type = "simple";
> +        User = cfg.user;
> +        Group = cfg.group;

cc @purcell since you have been active in this PR, and you are a maintainer for other *arr apps and might have an opinion :smile: 

Also, @purcell would you be willing to be a maintainer for `prowlarr` as well? Up to you.
