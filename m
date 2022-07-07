From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wcpg: init at 0.9
Date: Thu, 07 Jul 2022 15:33:00 +0000
Message-ID: <180538.rc916014125@nixpkgs.nixlore.dev>
In-Reply-To: <180538.patch.abe756d69163@nixpkgs.nixlore.dev>
References: <180538@nixpkgs.nixlore.dev> <180538.patch.abe756d69163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180538#discussion_r916014125
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/wcpg/default.nix b/pkgs/development/libraries/science/math/wcpg/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "wcpg";
> +  version = "0.9";
> +
> +  src = fetchFromGitHub {
> +    owner = "fixif";
> +    repo = "${pname}";
> +    rev = "${version}";

```suggestion
    repo = pname;
    rev = version;
```
