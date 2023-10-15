From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vesktop: init at 0.3.3
Date: Sun, 15 Oct 2023 13:19:15 +0000
Message-ID: <261006.rc1359877239@nixpkgs.nixlore.dev>
In-Reply-To: <261006.rc1359875021@nixpkgs.nixlore.dev>
References: <261006@nixpkgs.nixlore.dev> <261006.rc1359875021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261006#discussion_r1359877239
X-GitHub-Login: azahi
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

Does Discord come bundled with this application or it should be present on the system beforehand? If it's not bundled, maybe should we add it to runtime inputs (for example, wrap it to the PATH)?
