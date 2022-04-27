From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postrunner: init at 1.0.5
Date: Wed, 27 Apr 2022 09:40:22 +0000
Message-ID: <113317.rc859592992@nixpkgs.nixlore.dev>
In-Reply-To: <113317.patch.484cf053176d@nixpkgs.nixlore.dev>
References: <113317@nixpkgs.nixlore.dev> <113317.patch.484cf053176d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113317#discussion_r859592992
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/postrunner/default.nix b/pkgs/applications/misc/postrunner/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  passthru.tests = {
> +    simple-execution = callPackage ./tests.nix { };
> +  };
> +
> +
> +  meta = with lib; {
> +    description = "PostRunner is an application to manage FIT files produced by Garmin products";
> +    homepage    = "https://github.com/scrapper/postrunner.git";

```suggestion
    homepage    = "https://github.com/scrapper/postrunner";
```
