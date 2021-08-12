From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] listadmin: init at 2.73
Date: Thu, 12 Aug 2021 08:46:47 +0000
Message-ID: <133596.rc687514231@nixpkgs.nixlore.dev>
In-Reply-To: <133596.patch.53fc34dcf0dc@nixpkgs.nixlore.dev>
References: <133596@nixpkgs.nixlore.dev> <133596.patch.53fc34dcf0dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133596#discussion_r687514231
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/listadmin/default.nix b/pkgs/applications/networking/listadmin/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +        HTTPMessage URI HTTPDate TryTiny TextReform
> +        IOSocketSSL NetSSLeay NetINET6Glue EncodeLocale
> +        LWPProtocolhttps
> +        ]}"
> +  '';
> +
> +  meta = with lib; {
> +    description = "command line mailman moderator queue manipulation";

Please capitalize the first letter here
