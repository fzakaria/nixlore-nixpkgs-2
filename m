From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: add pointer to related nix option
Date: Tue, 28 Mar 2023 13:52:14 +0000
Message-ID: <222405.rc1150652580@nixpkgs.nixlore.dev>
In-Reply-To: <222405.patch.136e3dbdae82@nixpkgs.nixlore.dev>
References: <222405@nixpkgs.nixlore.dev> <222405.patch.136e3dbdae82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222405#discussion_r1150652580
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
> @@ -254,6 +254,11 @@ rec {
>      meta = with lib; {
>        homepage = "https://www.docker.com/";
>        description = "An open source project to pack, ship and run any application as a lightweight container";
> +      longDescription = ''
> +        Docker is a platform designed to help developers build, share, and run modern applications.
> +
> +        To enable the docker daemon on NixOS, set the `virtualisation.docker.enable` to `true`.

```suggestion
        To enable the docker daemon on NixOS, set the `virtualisation.docker.enable` option to `true`.
```
what was I thinking
