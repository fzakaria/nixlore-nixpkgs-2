From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whalebird: 4.5.2 -> 4.5.4
Date: Sun, 08 May 2022 23:45:55 +0000
Message-ID: <172104.rc867557415@nixpkgs.nixlore.dev>
In-Reply-To: <172104.patch.dcb178bff97a@nixpkgs.nixlore.dev>
References: <172104@nixpkgs.nixlore.dev> <172104.patch.dcb178bff97a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172104#discussion_r867557415
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -30511,7 +30511,7 @@ with pkgs;
>    weston = callPackage ../applications/window-managers/weston { };
>  
>    whalebird = callPackage ../applications/misc/whalebird {
> -    electron = electron_14;
> +    electron = electron_18;

Forgot about this one, as Electron 18 is the default, you can remove this part, or at least it would be redundant
