From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vesktop: init at 0.3.3
Date: Sun, 15 Oct 2023 13:16:26 +0000
Message-ID: <261006.rc1359876778@nixpkgs.nixlore.dev>
In-Reply-To: <261006.rc1359875021@nixpkgs.nixlore.dev>
References: <261006@nixpkgs.nixlore.dev> <261006.rc1359875021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261006#discussion_r1359876778
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
> @@ -0,0 +1,138 @@
> [...]
> +      keywords = [ "discord" "vencord" "electron" "chat" ];
> +    })
> +  ];
> +
> +  meta = with lib; {
> +    description = "An alternate client for Discord with Vencord built-in";
> +    homepage = "https://github.com/Vencord/Vesktop";
> +    license = licenses.gpl3Only;

Vesktop itself is purely GPL3. It just loads the Discord web app, which is obviously proprietary. It is really just a web browser with extra features.
