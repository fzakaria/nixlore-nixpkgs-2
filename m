From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yuzu-{ea,mainline}: {2901,1131} -> {2907,1137}
Date: Mon, 22 Aug 2022 12:14:42 +0000
Message-ID: <186683.rc951364905@nixpkgs.nixlore.dev>
In-Reply-To: <186683.rc950653977@nixpkgs.nixlore.dev>
References: <186683@nixpkgs.nixlore.dev> <186683.rc950653977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186683#discussion_r951364905
X-GitHub-Login: IvarWithoutBones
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

I was thinking that its just of a pointless alias, added around a year ago purely because another branch was introduced. It was added back then for backwards compatibility, and seeing how a while has passed now I figured I'd just remove it.

I don't feel strongly about this though, I'll add the alias back shortly 👍

I'm also curious; I've have seen a fair bit of other aliases being converted to a throw as well, would you consider all of those unfriendly?
