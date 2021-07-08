From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libuldaq: init at 1.2.0
Date: Thu, 08 Jul 2021 09:32:21 +0000
Message-ID: <129469.rc666030220@nixpkgs.nixlore.dev>
In-Reply-To: <129469.patch.37e62ac9f2e4@nixpkgs.nixlore.dev>
References: <129469@nixpkgs.nixlore.dev> <129469.patch.37e62ac9f2e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129469#discussion_r666030220
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libuldaq/default.nix b/pkgs/development/libraries/libuldaq/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "libuldaq";
> +  version = "1.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "mccdaq";
> +    repo = "uldaq";
> +    rev = "24ba881e81ceeb24ff924852c7f56dda072d0282";

```suggestion
    rev = "v${version}";
```
