From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginxModules.spnego-http-auth-nginx-module: init at 16.04.2020
Date: Mon, 08 Feb 2021 11:04:17 +0000
Message-ID: <111357.rc571957973@nixpkgs.nixlore.dev>
In-Reply-To: <111357.patch.e7d7c51df3e3@nixpkgs.nixlore.dev>
References: <111357@nixpkgs.nixlore.dev> <111357.patch.e7d7c51df3e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111357#discussion_r571957973
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
> @@ -370,6 +370,16 @@ in
>      };
>    };
>  
> +  spnego-http-auth = {
> +    src = fetchFromGitHub {
> +      name = "spnego-http-auth-nginx-module";

Can rename to `name = "spnego-http-auth";` ?
