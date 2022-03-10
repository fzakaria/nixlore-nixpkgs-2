From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkterm: init at 1.1.1
Date: Thu, 10 Mar 2022 19:46:40 +0000
Message-ID: <163581.rc824097159@nixpkgs.nixlore.dev>
In-Reply-To: <163581.patch.14f5d22b4e17@nixpkgs.nixlore.dev>
References: <163581@nixpkgs.nixlore.dev> <163581.patch.14f5d22b4e17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163581#discussion_r824097159
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gtkterm/default.nix b/pkgs/tools/misc/gtkterm/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    meson ninja pkg-config
> +  ];
> +
> +  buildInputs = [
> +    gtk3 vte libgudev
> +  ];
> +
> +  meta = with lib; {

Could you add `meta.mainProgram`?
