From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monitor: 0.10.0 -> 0.11.0
Date: Wed, 27 Oct 2021 19:16:24 +0000
Message-ID: <143173.rc737772184@nixpkgs.nixlore.dev>
In-Reply-To: <143173.patch.448c1fcf7632@nixpkgs.nixlore.dev>
References: <143173@nixpkgs.nixlore.dev> <143173.patch.448c1fcf7632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143173#discussion_r737772184
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/monitor/default.nix b/pkgs/applications/system/monitor/default.nix
> @@ -70,5 +77,6 @@ stdenv.mkDerivation rec {
>      maintainers = with maintainers; [ xiorcale ] ++ teams.pantheon.members;
>      platforms = platforms.linux;
>      license = licenses.gpl3;
> +    mainProgram = "com.github.stsdc.monitor";

Why has the executable such a weird name?
