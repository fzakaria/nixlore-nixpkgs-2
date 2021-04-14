From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] timg: init at v1.4.0
Date: Wed, 14 Apr 2021 07:33:55 +0000
Message-ID: <119394.rc613006698@nixpkgs.nixlore.dev>
In-Reply-To: <119394.patch.e53421e19564@nixpkgs.nixlore.dev>
References: <119394@nixpkgs.nixlore.dev> <119394.patch.e53421e19564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119394#discussion_r613006698
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/timg/default.nix b/pkgs/tools/graphics/timg/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "timg";
> +  version = "v1.4.0";
> +
> +  src = fetchFromGitHub{
> +    owner = "hzeller";
> +    repo = "timg";
> +    rev = version;

```suggestion
    rev = "v${version}";
```
