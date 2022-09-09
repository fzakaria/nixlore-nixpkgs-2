From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zix: init at unstable-2022-09-08
Date: Fri, 09 Sep 2022 22:37:36 +0000
Message-ID: <190526.rc967523264@nixpkgs.nixlore.dev>
In-Reply-To: <190526.patch.905471b97e7c@nixpkgs.nixlore.dev>
References: <190526@nixpkgs.nixlore.dev> <190526.patch.905471b97e7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190526#discussion_r967523264
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sord/default.nix b/pkgs/development/libraries/sord/default.nix
> @@ -1,31 +1,44 @@
> [...]
> -  # Commit picked in mitigation of #109729
> +  # Commit picked in mitigation of https://github.com/drobilla/sord/issues/5
>    src = fetchFromGitHub {
>      owner = "drobilla";
>      repo = pname;
> -    rev = "d2efdb2d026216449599350b55c2c85c0d3efb89";
> -    sha256 = "hHTwK+K6cj9MGO77a1IXiUZtEbXZ08cLGkYZ5eMOIVA=";
> +    rev = "c1dbc93568b9280e91c9b920d09d8648e0eda44e";

```suggestion
    rev = "v${version}";
```
