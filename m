From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webcord-vencord: init at 4.1.1
Date: Tue, 18 Apr 2023 06:18:59 +0000
Message-ID: <226343.rc1169543462@nixpkgs.nixlore.dev>
In-Reply-To: <226343.rc1169413323@nixpkgs.nixlore.dev>
References: <226343@nixpkgs.nixlore.dev> <226343.rc1169413323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226343#discussion_r1169543462
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/webcord/webcord-vencord/default.nix b/pkgs/applications/networking/instant-messengers/webcord/webcord-vencord/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +      })
> +    ];
> +  meta = with lib;
> +    old.meta
> +    // {
> +      description = "Webcord with Vencord web extension";
> +      license = licenses.gpl3Only;
> +      platforms = [ "x86_64-linux" ];

Since one of its dependencies, vencord, is marked as x86_64 for now

Should I not?
