From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Improvements to qgis and grass packaging, introduce qgis-ltr derivation
Date: Sun, 12 Dec 2021 14:26:01 +0000
Message-ID: <150286.rc767281953@nixpkgs.nixlore.dev>
In-Reply-To: <150286.patch.5c7230dae32b@nixpkgs.nixlore.dev>
References: <150286@nixpkgs.nixlore.dev> <150286.patch.5c7230dae32b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150286#discussion_r767281953
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/grass/default.nix b/pkgs/applications/gis/grass/default.nix
> @@ -1,24 +1,25 @@
> [...]
> +  version = "7.8.6";
>  
>    src = with lib; fetchFromGitHub {
>      owner = "OSGeo";
>      repo = "grass";
> -    rev = "${name}_${replaceStrings ["."] ["_"] version}";
> -    sha256 = "1amjk9rz7vw5ha7nyl5j2bfwj5if9w62nlwx5qbp1x7spldimlll";
> +    rev = "${version}";

```suggestion
    rev = version;
```
