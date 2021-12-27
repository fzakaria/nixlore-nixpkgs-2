From: "augu5te" <augu5te@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dearpygui: init at 1.1.3
Date: Mon, 27 Dec 2021 17:11:15 +0000
Message-ID: <152335.rc775581957@nixpkgs.nixlore.dev>
In-Reply-To: <152335.rc775578493@nixpkgs.nixlore.dev>
References: <152335@nixpkgs.nixlore.dev> <152335.rc775578493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152335#discussion_r775581957
X-GitHub-Login: augu5te
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dearpygui/default.nix b/pkgs/development/python-modules/dearpygui/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    cp -r ${imgui}/* Dependencies/imgui
> +  '';
> +
> +  # CMake needs to be run by setuptools rather than by its hook
> +  dontUseCmakeConfigure = true;
> +
> +  meta = with lib; {
> +    description = "An easy-to-use, dynamic, GPU-Accelerated, cross-platform graphical user interface toolkit(GUI) for Python. It is “built with” Dear ImGui.";

Sorry I didn't pay enough attention to the "expected" description format
