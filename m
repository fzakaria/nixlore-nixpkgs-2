From: "plabadens" <plabadens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dearpygui: init at 1.1.3
Date: Tue, 18 Jan 2022 12:23:09 +0000
Message-ID: <152335.rc786698889@nixpkgs.nixlore.dev>
In-Reply-To: <152335.patch.475bb2a607c4@nixpkgs.nixlore.dev>
References: <152335@nixpkgs.nixlore.dev> <152335.patch.475bb2a607c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152335#discussion_r786698889
X-GitHub-Login: plabadens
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
> +    description = "Cross-platform graphical user interface toolkit(GUI) for Python";

```suggestion
    description = "Cross-platform graphical user interface toolkit (GUI) for Python";
```
