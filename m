From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webcord-vencord: init at 4.1.1
Date: Sun, 16 Apr 2023 16:59:34 +0000
Message-ID: <226343.rc1167976482@nixpkgs.nixlore.dev>
In-Reply-To: <226343.rc1167957529@nixpkgs.nixlore.dev>
References: <226343@nixpkgs.nixlore.dev> <226343.rc1167957529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226343#discussion_r1167976482
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/webcord/webcord-vencord/default.nix b/pkgs/applications/networking/instant-messengers/webcord/webcord-vencord/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +      ];
> +    meta = with lib;
> +      old.meta
> +      // {
> +        license = licenses.gpl3Only;
> +        maintainers = with maintainers; [FlafyDev NotAShelf];
> +      };
> +  })

is that nixpkgs-fmt? if so then i made sure to format with it
