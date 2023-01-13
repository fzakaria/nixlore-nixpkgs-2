From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oauth2l: init at 1.3.0
Date: Fri, 13 Jan 2023 09:50:52 +0000
Message-ID: <210442.rc1069160799@nixpkgs.nixlore.dev>
In-Reply-To: <210442.patch.a9fe3a8a6fc1@nixpkgs.nixlore.dev>
References: <210442@nixpkgs.nixlore.dev> <210442.patch.a9fe3a8a6fc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210442#discussion_r1069160799
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/oauth2l/default.nix b/pkgs/tools/networking/oauth2l/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +let
> +  version = "1.3.0";
> +in
> +
> +buildGoModule {
> +  pname = "oauth2l";
> +  inherit version;

```suggestion
  inherit version;
  version = "1.3.0";
```
