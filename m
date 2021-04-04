From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-multi-rtmp: init at 0.2.6
Date: Sun, 04 Apr 2021 22:46:09 +0000
Message-ID: <118507.rc606863242@nixpkgs.nixlore.dev>
In-Reply-To: <118507.patch.3141ba7b5033@nixpkgs.nixlore.dev>
References: <118507@nixpkgs.nixlore.dev> <118507.patch.3141ba7b5033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118507#discussion_r606863242
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/obs-multi-rtmp.nix b/pkgs/applications/video/obs-studio/obs-multi-rtmp.nix
> @@ -0,0 +1,43 @@
> [...]
> +    ln -s $out/lib/obs-plugins/obs-multi-rtmp.so $out/share/obs/obs-plugins/obs-multi-rtmp/${pluginPath}
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/sorayuki/obs-multi-rtmp/";
> +    changelog = "https://github.com/sorayuki/obs-multi-rtmp/releases/tag/${version}";
> +    description = "Multi-site simultaneous broadcast plugin for OBS Studio";
> +    license = licenses.gpl2;

gpl2Only or gpl2Plus?
