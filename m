From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fteqw: init at unstable-2022-08-09
Date: Tue, 20 Sep 2022 13:53:28 +0000
Message-ID: <185825.rc975396290@nixpkgs.nixlore.dev>
In-Reply-To: <185825.patch.3b6038061197@nixpkgs.nixlore.dev>
References: <185825@nixpkgs.nixlore.dev> <185825.patch.3b6038061197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185825#discussion_r975396290
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/fteqw/default.nix b/pkgs/games/fteqw/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +      lib.optionalString (pkgName == "fteqw-dedicated") "Dedicated server for FTEQW" +
> +      lib.optionalString (pkgName == "fteqcc") "User friendly QuakeC compiler";
> +    longDescription = ''
> +    FTE is a game engine baed on QuakeWorld able to
> +    play games such as Quake 1, 2, 3, and Hexen 2.
> +    It includes various features such as extended map
> +    limits, vulkan and OpenGL renderers, a dedicated
> +    server, and fteqcc, for easier QuakeC development

```suggestion
      FTE is a game engine baed on QuakeWorld able to
      play games such as Quake 1, 2, 3, and Hexen 2.
      It includes various features such as extended map
      limits, vulkan and OpenGL renderers, a dedicated
      server, and fteqcc, for easier QuakeC development
```
