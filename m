From: "wirew0rm" <wirew0rm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scenebuilder: init at 15.0.1 + scenic-view: init at 11.0.2
Date: Wed, 27 Jan 2021 18:07:56 +0000
Message-ID: <110398.rc565524367@nixpkgs.nixlore.dev>
In-Reply-To: <110398.rc565041998@nixpkgs.nixlore.dev>
References: <110398@nixpkgs.nixlore.dev> <110398.rc565041998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110398#discussion_r565524367
X-GitHub-Login: wirew0rm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/scenebuilder/default.nix b/pkgs/development/tools/scenebuilder/default.nix
> @@ -0,0 +1,111 @@
> [...]
> +  desktopItems = [ desktopItem ];
> +
> +  meta = with lib; {
> +    description = "A visual, drag'n'drop, layout tool for designing JavaFX application user interfaces.";
> +    homepage = "https://gluonhq.com/products/scene-builder/";
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ wirew0rm ];
> +  };

I was not sure if the jdks on other platforms also contain the javafx modules.
