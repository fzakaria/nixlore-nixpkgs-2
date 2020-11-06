From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonmail-bridge: 1.2.3-1 -> 1.5.0
Date: Fri, 06 Nov 2020 21:51:40 +0000
Message-ID: <103037.rc519023436@nixpkgs.nixlore.dev>
In-Reply-To: <103037.patch.472b6f4f3308@nixpkgs.nixlore.dev>
References: <103037@nixpkgs.nixlore.dev> <103037.patch.472b6f4f3308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103037#discussion_r519023436
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/protonmail-bridge/default.nix b/pkgs/applications/networking/protonmail-bridge/default.nix
> @@ -1,73 +1,43 @@
> [...]
> -    homepage = "https://www.protonmail.com/bridge";
> -    license = licenses.mit;
> +  meta = with lib; {
> +    homepage = "https://github.com/ProtonMail/proton-bridge";
> +    changelog = "https://github.com/ProtonMail/proton-bridge/blob/master/Changelog.md";
> +    downloadPage = "https://github.com/ProtonMail/proton-bridge/releases";
> +    license = licenses.gpl3;
>      platforms = [ "x86_64-linux" ];

This should not be set if buildGoModule is used unless it does not work on all platforms go works on.
