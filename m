From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atlauncher: init at 3.4.28.1
Date: Sat, 17 Jun 2023 15:45:50 +0000
Message-ID: <237183.rc1233083229@nixpkgs.nixlore.dev>
In-Reply-To: <237183.patch.4908631f89d2@nixpkgs.nixlore.dev>
References: <237183@nixpkgs.nixlore.dev> <237183.patch.4908631f89d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237183#discussion_r1233083229
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/atlauncher/default.nix b/pkgs/games/atlauncher/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "atlauncher";
> +  version = "3.4.28.1";
> +
> +  src = fetchurl {
> +    url = "https://github.com/ATLauncher/ATLauncher/releases/download/v${version}/ATLauncher-${version}.jar";
> +    sha256 = "sha256-IIwDMazxUMQ7nGQk/4VEZicgCmCR4oR8UYtO36pCEq4=";

```suggestion
    hash = "sha256-IIwDMazxUMQ7nGQk/4VEZicgCmCR4oR8UYtO36pCEq4=";
```
