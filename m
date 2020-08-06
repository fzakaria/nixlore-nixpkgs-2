From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antimicro 2.3 -> antimicroX 3.0
Date: Thu, 06 Aug 2020 15:17:51 +0000
Message-ID: <91776.rc466488799@nixpkgs.nixlore.dev>
In-Reply-To: <91776.rc466477828@nixpkgs.nixlore.dev>
References: <91776@nixpkgs.nixlore.dev> <91776.rc466477828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91776#discussion_r466488799
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/antimicroX/default.nix b/pkgs/tools/misc/antimicroX/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    xorg.libXi
> +  ];
> +
> +  meta = with lib; {
> +    description = "GUI for mapping keyboard and mouse controls to a gamepad";
> +    inherit (src.meta) homepage;
> +    maintainers = with maintainers; [ jb55 ];
> +    license = licenses.gpl3;

Thanks, done in the new commit!
