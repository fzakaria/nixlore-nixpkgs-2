From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxmacmolplt: init at 7.7.2
Date: Mon, 06 Feb 2023 15:10:55 +0000
Message-ID: <214931.rc1097512944@nixpkgs.nixlore.dev>
In-Reply-To: <214931.patch.f1b553de8e22@nixpkgs.nixlore.dev>
References: <214931@nixpkgs.nixlore.dev> <214931.patch.f1b553de8e22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214931#discussion_r1097512944
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/wxmacmolplt/default.nix b/pkgs/applications/science/chemistry/wxmacmolplt/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  enableParallelBuilding = true;
> +
> +  meta = with lib; {
> +    description = "Graphical user inteface for GAMESS-US";
> +    homepage = "https://brettbode.github.io/wxmacmolplt/";
> +    license = licenses.gpl2Plus;
> +    maintainers = with maintainers; [ sheepforce markuskowa ];

The build fails on darwin. 
```suggestion
    maintainers = with maintainers; [ sheepforce markuskowa ];
    platforms = platforms.linux;
```
