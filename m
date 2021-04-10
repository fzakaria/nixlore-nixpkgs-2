From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-websocket: init at 4.9.0
Date: Sat, 10 Apr 2021 16:48:47 +0000
Message-ID: <119057.rc611066972@nixpkgs.nixlore.dev>
In-Reply-To: <119057.rc611065786@nixpkgs.nixlore.dev>
References: <119057@nixpkgs.nixlore.dev> <119057.rc611065786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119057#discussion_r611066972
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/obs-websocket.nix b/pkgs/applications/video/obs-studio/obs-websocket.nix
> @@ -0,0 +1,51 @@
> [...]
> +    ln -s $out/lib/obs-plugins/obs-websocket.so $out/share/obs/obs-plugins/obs-websocket/${pluginPath}
> +  '';
> +
> +  meta = with lib; {
> +    description = "Remote-control OBS Studio through WebSockets";
> +    homepage = "https://github.com/Palakis/obs-websocket";
> +    maintainers = with maintainers; [ erdnaxe ];
> +    license = licenses.gpl2;

From the LICENSE:
>    This program is free software; you can redistribute it and/or modify
>    it under the terms of the GNU General Public License as published by
>    the Free Software Foundation; either version 2 of the License, or
>    (at your option) any later version.

So I guess it's gpl2Plus?
