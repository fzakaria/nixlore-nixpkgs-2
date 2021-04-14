From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kotatogram-desktop: 1.2 -> 1.4
Date: Wed, 14 Apr 2021 12:31:08 +0000
Message-ID: <119390.rc613203651@nixpkgs.nixlore.dev>
In-Reply-To: <119390.rc613200020@nixpkgs.nixlore.dev>
References: <119390@nixpkgs.nixlore.dev> <119390.rc613200020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119390#discussion_r613203651
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23950,7 +23950,7 @@ in
>  
>    kooha = callPackage ../applications/video/kooha { };
>  
> -  kotatogram-desktop = libsForQt514.callPackage ../applications/networking/instant-messengers/telegram/kotatogram-desktop { };
> +  kotatogram-desktop = qt5.callPackage ../applications/networking/instant-messengers/telegram/kotatogram-desktop { };

I'm not sure whether this is correct. This derivation is almost a copy of the tdesktop's derivation and it uses qt5.callPackage.
