From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deluge-1_x: add removal warning
Date: Tue, 19 Jan 2021 17:06:46 +0000
Message-ID: <107281.rc560338704@nixpkgs.nixlore.dev>
In-Reply-To: <107281.rc560232403@nixpkgs.nixlore.dev>
References: <107281@nixpkgs.nixlore.dev> <107281.rc560232403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107281#discussion_r560338704
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -879,4 +879,11 @@ mapAliases ({
>      sddm
>    ;
>  
> +  /* https://github.com/NixOS/nixpkgs/issues/107280 */
> +  deluge-1_x = lib.trivial.warn ''
> +    Deluge 1.x will be removed in NixOS 21.09. Please back up your configuration

@Mic92: The next one is 21.05, and the one after that 21.11. See this PR here: https://github.com/NixOS/nixpkgs/pull/108899
