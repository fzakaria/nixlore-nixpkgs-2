From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itd: init at 0.0.9
Date: Fri, 11 Nov 2022 07:16:43 +0000
Message-ID: <200093.rc1019912775@nixpkgs.nixlore.dev>
In-Reply-To: <200093.rc1016938610@nixpkgs.nixlore.dev>
References: <200093@nixpkgs.nixlore.dev> <200093.rc1016938610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200093#discussion_r1019912775
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/itd/default.nix b/pkgs/applications/misc/itd/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "itd is a daemon to interact with the PineTime running InfiniTime";
> +    homepage = "https://gitea.arsenm.dev/Arsen6331/itd";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ mindavi ];
> +  };

Yep, thanks!
