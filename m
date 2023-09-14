From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprkeys: init at 1.0.3
Date: Thu, 14 Sep 2023 06:45:28 +0000
Message-ID: <241201.rc1325437446@nixpkgs.nixlore.dev>
In-Reply-To: <241201.rc1320636710@nixpkgs.nixlore.dev>
References: <241201@nixpkgs.nixlore.dev> <241201.rc1320636710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241201#discussion_r1325437446
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hyprkeys/default.nix b/pkgs/applications/misc/hyprkeys/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +      --fish <($out/bin/hyprkeys completion fish) \
> +      --zsh <($out/bin/hyprkeys completion zsh)
> +  '';
> +
> +  meta = with lib; {
> +    description = "A simple, scriptable keybind retrieval utility for Hyprland";
> +    homepage = "https://github.com/hyprland-community/Hyprkeys";
> +    license = licenses.gpl3;

gpl3Only/Plus does not refer to the presence of other licenses, but to the presence of the "or any later version" wording.

Is Hyprkeys released under GPL version 3 or any later version (sometimes called GPLv3+) or GPL version 3 only? I can't find any license header in the repo. @NotAShelf could you clarify here and/or add a note and/or license headers to the upstream repo?
