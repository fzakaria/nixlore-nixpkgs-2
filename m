From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yuzu-{ea,mainline}: {2901,1131} -> {2907,1137}
Date: Mon, 22 Aug 2022 14:17:32 +0000
Message-ID: <186683.rc951497942@nixpkgs.nixlore.dev>
In-Reply-To: <186683.rc950653977@nixpkgs.nixlore.dev>
References: <186683@nixpkgs.nixlore.dev> <186683.rc950653977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186683#discussion_r951497942
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1548,7 +1548,8 @@ mapAliases ({
>    youtubeDL = throw "'youtubeDL' has been renamed to/replaced by 'youtube-dl'"; # Converted to throw 2022-02-22
>    ytop = throw "ytop has been abandoned by upstream. Consider switching to bottom instead";
>    yubikey-neo-manager = throw "yubikey-neo-manager has been removed because it was broken. Use yubikey-manager-qt instead"; # Added 2021-03-08
> -  yuzu = yuzu-mainline; # Added 2021-01-25
> +  yuzu-ea = yuzu-early-access; # Added 2022-08-18
> +  yuzu = throw "'yuzu' has been renamed to 'yuzu-mainline'"; # Converted to throw throw 2022-08-18

> I was thinking that its just of a pointless alias, added around a year ago purely because another branch was introduced. It was added back then for backwards compatibility, and seeing how a while has passed now I figured I'd just remove it.

I only recently started using Yuzu, and I think being able to `nix-shell -p yuzu` without being aware of the different branches is worth the alias.
