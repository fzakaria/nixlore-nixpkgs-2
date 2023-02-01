From: "msm-code" <msm-code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jazz2: init at 1.8.0
Date: Wed, 01 Feb 2023 00:40:18 +0000
Message-ID: <212426.rc1092631743@nixpkgs.nixlore.dev>
In-Reply-To: <212426.rc1088467665@nixpkgs.nixlore.dev>
References: <212426@nixpkgs.nixlore.dev> <212426.rc1088467665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212426#discussion_r1092631743
X-GitHub-Login: msm-code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/jazz2/default.nix b/pkgs/games/jazz2/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  propagatedBuildInputs = [ xorg.libSM xorg.libICE xorg.libXext ];
> +
> +  cmakeFlags = [
> +    "-DNCINE_DOWNLOAD_DEPENDENCIES=OFF"
> +    "-DGLFW_INCLUDE_DIR=${glfw}/include/GLFW"
> +    "-DLIBOPENMPT_INCLUDE_DIR=${libopenmpt.dev}/include/libopenmpt"
> +    "-DNCINE_LINUX_PACKAGE=${pname}"
> +    "-DNCINE_OVERRIDE_CONTENT_PATH=/run/current-system/sw/share/${pname}/Content"

Can you explain what it does, and what needs to be patched in order to fix this (maybe also link to upstream discussion/docs about this)?

I can help with patching if there's no better solution.
