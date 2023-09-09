From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprkeys: init at 1.0.3
Date: Sat, 09 Sep 2023 19:35:05 +0000
Message-ID: <241201.rc1320636710@nixpkgs.nixlore.dev>
In-Reply-To: <241201.r1618686595@nixpkgs.nixlore.dev>
References: <241201@nixpkgs.nixlore.dev> <241201.r1618686595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241201#discussion_r1320636710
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

Use either gpl3Plus or gpl3Only
