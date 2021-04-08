From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: 1.14.0 -> 1.15.1
Date: Thu, 08 Apr 2021 18:52:25 +0000
Message-ID: <118647.rc610003702@nixpkgs.nixlore.dev>
In-Reply-To: <118647.patch.6378cdebada6@nixpkgs.nixlore.dev>
References: <118647@nixpkgs.nixlore.dev> <118647.patch.6378cdebada6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118647#discussion_r610003702
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/syncthing/default.nix b/pkgs/applications/networking/syncthing/default.nix
> @@ -3,23 +3,20 @@
>  let
>    common = { stname, target, postInstall ? "" }:
>      buildGoModule rec {
> -      version = "1.14.0";
> +      version = "1.15.1";
>        name = "${stname}-${version}";

```suggestion
      pname = stname;
      version = "1.15.1";
```
