From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] obs-studio: add plugin wrapper
Date: Mon, 14 Jun 2021 12:53:52 +0000
Message-ID: <125308.rc650920030@nixpkgs.nixlore.dev>
In-Reply-To: <125308.patch.552394dc8c67@nixpkgs.nixlore.dev>
References: <125308@nixpkgs.nixlore.dev> <125308.patch.552394dc8c67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125308#discussion_r650920030
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/wlrobs.nix b/pkgs/applications/video/obs-studio/plugins/wlrobs.nix
> @@ -0,0 +1,26 @@
> [...]
> +  nativeBuildInputs = [ meson pkg-config ninja ];
> +  buildInputs = [ wayland obs-studio libX11 ];
> +
> +  meta = with lib; {
> +    description = "An obs-studio plugin that allows you to screen capture on wlroots based wayland compositors";
> +    homepage = "https://hg.sr.ht/~scoopta/wlrobs";
> +    maintainers = with maintainers; [ grahamc V ];
> +    license = licenses.gpl3;

gpl3Only or gpl3Plus?
