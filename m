From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nordzy-icon-theme: init at unstable-2021-12-14
Date: Fri, 24 Dec 2021 14:47:27 +0000
Message-ID: <150488.rc775032962@nixpkgs.nixlore.dev>
In-Reply-To: <150488.patch.c42362918379@nixpkgs.nixlore.dev>
References: <150488@nixpkgs.nixlore.dev> <150488.patch.c42362918379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150488#discussion_r775032962
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/nordzy-icon-theme/default.nix b/pkgs/data/icons/nordzy-icon-theme/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  dontFixup = true;
> +
> +  meta = with lib; {
> +    description = "A free and open source icon theme using the Nord color palette and based on WhiteSur and Numix Icon Theme";
> +    homepage = "https://github.com/alvatip/Nordzy-icon";
> +    license = licenses.gpl3;
> +    platforms = [ "x86_64-linux" ];

It's just some shell code, it should run on any platform, no?
