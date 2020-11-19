From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-move-transition: init at 2.0.2
Date: Thu, 19 Nov 2020 20:58:02 +0000
Message-ID: <104104.rc527193672@nixpkgs.nixlore.dev>
In-Reply-To: <104104.rc527185740@nixpkgs.nixlore.dev>
References: <104104@nixpkgs.nixlore.dev> <104104.rc527185740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104104#discussion_r527193672
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/obs-move-transition.nix b/pkgs/applications/video/obs-studio/obs-move-transition.nix
> @@ -0,0 +1,66 @@
> [...]
> +    ln -s $out/lib/obs-plugins/move-transition.so $out/share/obs/obs-plugins/move-transition/${pluginPath}
> +  '';
> +
> +  meta = with lib; {
> +    description = "Plugin for OBS Studio to move source to a new position during scene transition";
> +    homepage = "https://github.com/exeldro/obs-move-transition";
> +    maintainers = with maintainers; [ starcraft66 ];
> +    license = licenses.gpl2;

Code under the WTFPL can freely be relicensed to other licenses. I have asked for clarification upstream regarding the GPL issue.
