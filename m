From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] owncloud-client: 4.2.0 -> 5.0.0
Date: Sun, 22 Oct 2023 16:51:33 +0000
Message-ID: <259634.rc1367936298@nixpkgs.nixlore.dev>
In-Reply-To: <259634.rc1367932945@nixpkgs.nixlore.dev>
References: <259634@nixpkgs.nixlore.dev> <259634.rc1367932945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259634#discussion_r1367936298
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ow/owncloud-client/package.nix b/pkgs/by-name/ow/owncloud-client/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  wrapQtAppsHook = true;
> +
> +  meta = with lib; {
> +    description = "Synchronise your ownCloud with your computer using this desktop client";
> +    homepage = "https://owncloud.org";
> +    maintainers = with maintainers; [ qknight hellwolf ];
> +    platforms = platforms.all;

done
