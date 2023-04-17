From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-screenaudio: init at 1.8.0
Date: Mon, 17 Apr 2023 20:00:14 +0000
Message-ID: <199379.rc1169213294@nixpkgs.nixlore.dev>
In-Reply-To: <199379.patch.343da95e520d@nixpkgs.nixlore.dev>
References: <199379@nixpkgs.nixlore.dev> <199379.patch.343da95e520d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199379#discussion_r1169213294
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord-screenaudio/default.nix b/pkgs/applications/networking/instant-messengers/discord-screenaudio/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    qtbase
> +    qtwebengine
> +    knotifications
> +    kxmlgui
> +    kglobalaccel

These packages might be able to be moved to `nativeBuildInputs`
