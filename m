From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] Support more FUSE packages on Darwin
Date: Thu, 01 Apr 2021 19:03:34 +0000
Message-ID: <118269.rc605882391@nixpkgs.nixlore.dev>
In-Reply-To: <118269.patch.c3614f71a2e3@nixpkgs.nixlore.dev>
References: <118269@nixpkgs.nixlore.dev> <118269.patch.c3614f71a2e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118269#discussion_r605882391
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sync/acd_cli/default.nix b/pkgs/applications/networking/sync/acd_cli/default.nix
> @@ -34,7 +34,7 @@ buildPythonApplication rec {
>      description = "A command line interface and FUSE filesystem for Amazon Cloud Drive";
>      homepage = "https://github.com/yadayada/acd_cli";
>      license = licenses.gpl2;
> -    platforms = platforms.linux;
> +    platforms = with platforms; darwin ++ linux;

```suggestion
```
buildPythonApplication already sets this
