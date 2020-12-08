From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] siril: init at 0.99.6
Date: Tue, 08 Dec 2020 04:17:02 +0000
Message-ID: <103338.rc538022111@nixpkgs.nixlore.dev>
In-Reply-To: <103338.patch.0d1a3caeb6f0@nixpkgs.nixlore.dev>
References: <103338@nixpkgs.nixlore.dev> <103338.patch.0d1a3caeb6f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103338#discussion_r538022111
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/librtprocess/default.nix b/pkgs/development/libraries/librtprocess/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "librtprocess";
> +  version = "0.11.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "CarVac";
> +    repo = "${pname}";
> +    rev = "${version}";

```suggestion
    repo = pname;
    rev = version;
```
