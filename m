From: "GenericNerdyUsername" <GenericNerdyUsername@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abaddon: init at 0.1.10
Date: Sun, 30 Apr 2023 16:15:08 +0000
Message-ID: <227776.rc1181257120@nixpkgs.nixlore.dev>
In-Reply-To: <227776.rc1181244388@nixpkgs.nixlore.dev>
References: <227776@nixpkgs.nixlore.dev> <227776.rc1181244388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227776#discussion_r1181257120
X-GitHub-Login: GenericNerdyUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/abaddon/default.nix b/pkgs/applications/networking/instant-messengers/abaddon/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "A discord client reimplementation, written in C++";
> +    homepage = "https://github.com/uowuo/abaddon";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ genericnerdyusername ];
> +    platforms = [ "x86_64-linux" ];

should the `lib` prefix be dropped bc of the `with lib;`?
