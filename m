From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] kodi: addon updates
Date: Fri, 25 Nov 2022 21:16:11 +0000
Message-ID: <201836.rc1032688448@nixpkgs.nixlore.dev>
In-Reply-To: <201836.patch.413c4d4d8e1d@nixpkgs.nixlore.dev>
References: <201836@nixpkgs.nixlore.dev> <201836.patch.413c4d4d8e1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201836#discussion_r1032688448
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/addons/keymap/default.nix b/pkgs/applications/video/kodi/addons/keymap/default.nix
> @@ -1,20 +1,26 @@
> [...]
>    namespace = "script.keymap";
> -  version = "1.1.3+matrix.1";
> +  version = "1.1.4";
>  
>    src = fetchzip {
>      url = "https://mirrors.kodi.tv/addons/matrix/${namespace}/${namespace}-${version}.zip";
> -    sha256 = "1icrailzpf60nw62xd0khqdp66dnr473m2aa9wzpmkk3qj1ay6jv";
> +    sha256 = "eWzMqsE8H0wUvPyd3wvjiaXEg4+sgkQ3CQYjE0VS+9g=";

installs and works fine
