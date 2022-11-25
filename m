From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] kodi: addon updates
Date: Fri, 25 Nov 2022 21:09:38 +0000
Message-ID: <201836.rc1032686903@nixpkgs.nixlore.dev>
In-Reply-To: <201836.patch.e074b1c7d740@nixpkgs.nixlore.dev>
References: <201836@nixpkgs.nixlore.dev> <201836.patch.e074b1c7d740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201836#discussion_r1032686903
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/addons/jellyfin/default.nix b/pkgs/applications/video/kodi/addons/jellyfin/default.nix
> @@ -5,13 +5,13 @@ in
> [...]
> +  version = "0.7.9";
>  
>    src = fetchFromGitHub {
>      owner = "jellyfin";
>      repo = "jellyfin-kodi";
>      rev = "v${version}";
> -    sha256 = "06glhnpayldficvvhlkbxg7zizl2wqms66fnc3p63nm3y7mqa9dd";
> +    sha256 = "sha256-tXwVk9nRm5ZgLpNEWr28dV5Pf52UEPV4ZAG5LPz/IXA=";

installs fine, not tested anything past login
