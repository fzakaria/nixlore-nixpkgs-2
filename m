From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udevil: refactor and fix #35650
Date: Mon, 05 Jul 2021 18:54:37 +0000
Message-ID: <128841.rc664090730@nixpkgs.nixlore.dev>
In-Reply-To: <128841.patch.ec5c08171518@nixpkgs.nixlore.dev>
References: <128841@nixpkgs.nixlore.dev> <128841.patch.ec5c08171518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128841#discussion_r664090730
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/udevil/default.nix b/pkgs/applications/misc/udevil/default.nix
> @@ -1,12 +1,20 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "udevil";
> +  version = "0.4.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "IgnorantGuru";
> +    repo = "udevil";
> +    rev = "77a61806fadbf19f02072df1aa67191fc375c35d";

```suggestion
    rev = version;
```
