From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webcord-vencord: init at 4.1.1
Date: Tue, 18 Apr 2023 02:00:16 +0000
Message-ID: <226343.rc1169413208@nixpkgs.nixlore.dev>
In-Reply-To: <226343.patch.75d51afa426c@nixpkgs.nixlore.dev>
References: <226343@nixpkgs.nixlore.dev> <226343.patch.75d51afa426c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226343#discussion_r1169413208
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/webcord/webcord-vencord/default.nix b/pkgs/applications/networking/instant-messengers/webcord/webcord-vencord/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +        vencord = callPackage ./vencord-web-extension { };
> +      })
> +    ];
> +  meta = with lib;
> +    old.meta
> +    // {
> +      description = "Webcord with Vencord web extension";
> +      license = licenses.gpl3Only;

I don't think this is how the licensing works -- Webcord is MIT, Vencord is GPL.
