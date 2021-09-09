From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux-router: init at 0.6.2
Date: Thu, 09 Sep 2021 22:03:18 +0000
Message-ID: <137133.rc705731596@nixpkgs.nixlore.dev>
In-Reply-To: <137133.rc705230260@nixpkgs.nixlore.dev>
References: <137133@nixpkgs.nixlore.dev> <137133.rc705230260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137133#discussion_r705731596
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/linux-router/default.nix b/pkgs/tools/networking/linux-router/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +  '';
> +
> +  meta = let
> +      homepage = https://github.com/garywill/linux-router;
> +    in
> +    {
> +      inherit homepage;
> +      description = "Set Linux as router in one command. Support Internet sharing, redsocks, Wifi hotspot, IPv6. Can also be used for routing VM/containers";

I think it is too long. Package descriptions are typically not more than one sentence (https://nixos.org/manual/nixpkgs/stable/#var-meta-description). You also have the long description which lists all these features.
