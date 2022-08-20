From: "eigengrau" <eigengrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] x-create-mouse-void: init at 0.1
Date: Sat, 20 Aug 2022 08:25:21 +0000
Message-ID: <180641.rc950668004@nixpkgs.nixlore.dev>
In-Reply-To: <180641.rc949877909@nixpkgs.nixlore.dev>
References: <180641@nixpkgs.nixlore.dev> <180641.rc949877909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180641#discussion_r950668004
X-GitHub-Login: eigengrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/x-create-mouse-void/default.nix b/pkgs/applications/window-managers/x-create-mouse-void/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/cas--/XCreateMouseVoid";
> +    description =
> +      "Creates an undecorated black window and prevents the mouse from entering that window";
> +    platforms = platforms.unix;
> +    license = ''

Thanks! Amended…
