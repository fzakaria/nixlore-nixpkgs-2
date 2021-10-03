From: "montag451" <montag451@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webcat: init at unstable-2021-09-06
Date: Sun, 03 Oct 2021 15:28:08 +0000
Message-ID: <140202.rc720844875@nixpkgs.nixlore.dev>
In-Reply-To: <140202.rc720738043@nixpkgs.nixlore.dev>
References: <140202@nixpkgs.nixlore.dev> <140202.rc720738043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140202#discussion_r720844875
X-GitHub-Login: montag451
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/webcat/default.nix b/pkgs/tools/misc/webcat/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  };
> +
> +  vendorSha256 = "1apnra58mqrazbq53f0qlqnyyhjdvvdz995yridxva0fxmwpwcjy";
> +
> +  meta = with lib; {
> +    homepage = "https://rumpelsepp.org/blog/ssh-through-websocket/";
> +    description = "The lightweight swiss army knife for websockets";
> +    license = licenses.gpl3Plus;

To be honest, I don't know. I've followed the advice of @Pacman99 but you may be right. I will switch back to `gpl3Only`
