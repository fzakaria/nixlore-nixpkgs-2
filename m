From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] input-remapper: init at unstable-2022-02-09 (and add nixos module)
Date: Mon, 17 Jan 2022 16:12:25 +0000
Message-ID: <155290.rc786143615@nixpkgs.nixlore.dev>
In-Reply-To: <155290.rc785845638@nixpkgs.nixlore.dev>
References: <155290@nixpkgs.nixlore.dev> <155290.rc785845638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155290#discussion_r786143615
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/input-remapper/default.nix b/pkgs/tools/inputmethods/input-remapper/default.nix
> @@ -0,0 +1,160 @@
> [...]
> +, setuptools
> +, evdev
> +, pydbus
> +, psutil
> +, fetchFromGitHub
> +, buildPythonApplication
> +, procps
> +, writeShellScriptBin

Will remove, was using it earlier and forgot to remove it. Hopefully the others are all used.
