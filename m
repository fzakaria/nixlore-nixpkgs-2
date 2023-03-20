From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haxe_3_2, haxe_3_4: drop
Date: Mon, 20 Mar 2023 14:56:18 +0000
Message-ID: <221271.rc1142249616@nixpkgs.nixlore.dev>
In-Reply-To: <221271.patch.93beb1e9169c@nixpkgs.nixlore.dev>
References: <221271@nixpkgs.nixlore.dev> <221271.patch.93beb1e9169c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221271#discussion_r1142249616
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -636,6 +636,8 @@ mapAliases ({
>    hardlink = throw "hardlink was merged into util-linux since 2019-06-14."; # Added 2022-08-12
>    inherit (harePackages) hare harec; # Added 2022-08-10
>    hawkthorne = throw "hawkthorne has been removed because it depended on a broken version of love"; # Added 2022-01-15
> +  haxe_3_2 = throw "'haxe_3_2' has been renamed to/replaced by 'haxe'"; # Added 2023-03-15

Has been removed?
