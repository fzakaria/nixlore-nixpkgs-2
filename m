From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-studio-plugins.obs-livesplit-one: init at 0.2.0
Date: Tue, 24 Jan 2023 07:56:10 +0000
Message-ID: <212262.rc1084909488@nixpkgs.nixlore.dev>
In-Reply-To: <212262.r1266987541@nixpkgs.nixlore.dev>
References: <212262@nixpkgs.nixlore.dev> <212262.r1266987541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212262#discussion_r1084909488
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-livesplit-one.nix b/pkgs/applications/video/obs-studio/plugins/obs-livesplit-one.nix
> @@ -0,0 +1,37 @@
> [...]
> +    mv $out/lib/libobs_livesplit_one.so $out/lib/obs-plugins/obs-livesplit-one.so
> +  '';
> +
> +  meta = with lib; {
> +    description = "OBS Studio plugin for adding LiveSplit One as a source";
> +    homepage = "https://github.com/CryZe/obs-livesplit-one";
> +    license = with licenses; [ asl20 mit ];
> +    maintainers = [ ];

Please add yourself as a package maintainer.

Add yourself to [maintainer-list.nix](https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix) in a separate commit with message "maintainers: add bauke", then set `maintainers = [ maintainers.bauke ];` here.
