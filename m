From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dorion: init at 1.0.1
Date: Sun, 03 Sep 2023 12:06:56 +0000
Message-ID: <252627.rc1314243487@nixpkgs.nixlore.dev>
In-Reply-To: <252627.rc1313991878@nixpkgs.nixlore.dev>
References: <252627@nixpkgs.nixlore.dev> <252627.rc1313991878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252627#discussion_r1314243487
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/dorion/default.nix b/pkgs/applications/networking/instant-messengers/dorion/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  version = "1.0.1";
> +
> +  src = fetchurl {
> +    url = "https://github.com/SpikeHD/Dorion/releases/download/v${version}/Dorion_${version}_amd64.deb";
> +    sha256 = "sha256-IYqJ5mz+XGHf4GVSW2Mq/z8xWLs4Y4KRWZ6fAtIg2tk=";
> +  };
> +
> +  runtimeDependencies = [

https://github.com/NixOS/nixpkgs/blob/master/doc/hooks/autopatchelf.section.md
> You can also specify a runtimeDependencies variable which lists dependencies to be unconditionally added to rpath of all executables. This is useful for programs that use dlopen 3 to load libraries at runtime.
