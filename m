From: "thenonameguy" <thenonameguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dot-http: remove at 0.2.0
Date: Mon, 16 Jan 2023 20:15:20 +0000
Message-ID: <203055.rc1071557016@nixpkgs.nixlore.dev>
In-Reply-To: <203055.patch.fe91cc497de7@nixpkgs.nixlore.dev>
References: <203055@nixpkgs.nixlore.dev> <203055.patch.fe91cc497de7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203055#discussion_r1071557016
X-GitHub-Login: thenonameguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -374,10 +374,11 @@ mapAliases ({
> [...]
>    dolphinEmu = dolphin-emu; # Added 2021-11-10
>    dolphinEmuMaster = dolphin-emu-beta; # Added 2021-11-10
> +  dot-http = throw "'dot-http' has been removed: abandoned by upstream. Use hurl instead."; # Added 2023-01-16
>    dotnet-netcore = dotnet-runtime; # Added 2021-10-07
>    double_conversion = throw "'double_conversion' has been renamed to/replaced by 'double-conversion'"; # Converted to throw 2022-02-22
> -  dragon-drop = throw "'dragon-drop' has been removed in favor of 'xdragon'"; # Added 2022-04-10;
>    draftsight = throw "draftsight has been removed, no longer available as freeware"; # Added 2020-08-14
> +  dragon-drop = throw "'dragon-drop' has been removed in favor of 'xdragon'"; # Added 2022-04-10;

This was in non-alphabetical order in this section. Figured it does not deserve it's own commit.
