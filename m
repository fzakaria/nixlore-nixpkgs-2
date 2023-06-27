From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gdlauncher: init at 1.1.30
Date: Tue, 27 Jun 2023 21:27:28 +0000
Message-ID: <240023.rc1244380129@nixpkgs.nixlore.dev>
In-Reply-To: <240023.patch.3a181b6f9d04@nixpkgs.nixlore.dev>
References: <240023@nixpkgs.nixlore.dev> <240023.patch.3a181b6f9d04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240023#discussion_r1244380129
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gdlauncher/default.nix b/pkgs/games/gdlauncher/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "A simple, yet powerful Minecraft custom launcher with a strong focus on the user experience";
> +    homepage = "https://gdlauncher.com/";
> +    changelog = "https://github.com/gorilla-devs/GDLauncher/releases/tag/v${version}";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ "PassiveLemon" ];

Please add a entry in the `maintainers/maintainer-list.nix` file and call the commit `maintainers: add $nickname`
