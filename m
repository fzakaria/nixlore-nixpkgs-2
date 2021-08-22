From: "rski" <rski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.awesome-wm-widgets: init at a83ba6ff7
Date: Sun, 22 Aug 2021 14:40:28 +0000
Message-ID: <135272.rc693512142@nixpkgs.nixlore.dev>
In-Reply-To: <135272.rc693508442@nixpkgs.nixlore.dev>
References: <135272@nixpkgs.nixlore.dev> <135272.rc693508442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135272#discussion_r693512142
X-GitHub-Login: rski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
> @@ -132,6 +138,43 @@ with self; {
>      };
>    };
>  
> +  awesome-wm-widgets = toLuaModule(stdenv.mkDerivation rec {
> +    pname = "awesome-wm-widgets";
> +    version = "a83ba6ff7";

ah ok, I was wondering about what to use for a version. Should be done now.
