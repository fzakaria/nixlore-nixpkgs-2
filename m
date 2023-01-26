From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dave: use buildGoModule
Date: Thu, 26 Jan 2023 15:30:01 +0000
Message-ID: <212601.rc1088000682@nixpkgs.nixlore.dev>
In-Reply-To: <212601.patch.fa62da13c225@nixpkgs.nixlore.dev>
References: <212601@nixpkgs.nixlore.dev> <212601.patch.fa62da13c225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212601#discussion_r1088000682
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/dave/default.nix b/pkgs/servers/http/dave/default.nix
> @@ -1,28 +1,36 @@
> [...]
> -  ldflags =
> -    [ "-s" "-w" "-X main.version=${version}" "-X main.builtBy=nixpkgs" ];
> +  ldflags = [ "-s" "-w" "-X main.version=${version}" "-X main.builtBy=nixpkgs" ];
>  
>    meta = with lib; {
>      homepage = "https://github.com/micromata/dave";
>      description =
>        "A totally simple and very easy to configure stand alone webdav server";

```suggestion
    description = "Totally simple and very easy to configure stand alone webdav server";
```
