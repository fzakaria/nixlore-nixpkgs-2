From: "Myaats" <Myaats@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] steamos-devkit: init at 0.20221101
Date: Sat, 19 Nov 2022 11:55:22 +0000
Message-ID: <201671.rc1027080703@nixpkgs.nixlore.dev>
In-Reply-To: <201671.rc1027022655@nixpkgs.nixlore.dev>
References: <201671@nixpkgs.nixlore.dev> <201671.rc1027022655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201671#discussion_r1027080703
X-GitHub-Login: Myaats
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/steamos-devkit/default.nix b/pkgs/development/tools/steamos-devkit/default.nix
> @@ -0,0 +1,117 @@
> [...]
> +    name = "pyimgui";
> +    version = "1f095af5886f424ee12f26fa93b108b6420fafa4"; # 2.0 dev
> +
> +    src = fetchFromGitHub {
> +      owner = "pyimgui";
> +      repo = "pyimgui";
> +      rev = version;
> +      fetchSubmodules = true;

pyimgui uses cython to build imgui and generate bindings, it would require more than just replacing the path to make it use the nixpkgs package.
