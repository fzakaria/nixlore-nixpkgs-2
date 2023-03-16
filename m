From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xivlauncher: add explicit dependency on aria2
Date: Thu, 16 Mar 2023 19:57:55 +0000
Message-ID: <221196.rc1139292637@nixpkgs.nixlore.dev>
In-Reply-To: <221196.rc1139253795@nixpkgs.nixlore.dev>
References: <221196@nixpkgs.nixlore.dev> <221196.rc1139253795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221196#discussion_r1139292637
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/xivlauncher/default.nix b/pkgs/games/xivlauncher/default.nix
> @@ -44,6 +44,9 @@ in
>          --replace 'exec' 'exec ${steam-run}/bin/steam-run'
>      '' + ''
>        wrapProgram $out/bin/XIVLauncher.Core --prefix GST_PLUGIN_SYSTEM_PATH_1_0 ":" "$GST_PLUGIN_SYSTEM_PATH_1_0"
> +      # the reference to aria2 gets mangled and isn't detectable by nix: https://github.com/NixOS/nixpkgs/issues/220065

done!
