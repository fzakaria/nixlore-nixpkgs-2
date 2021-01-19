From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deluge-1_x: add removal warning
Date: Tue, 19 Jan 2021 16:17:36 +0000
Message-ID: <107281.rc560301447@nixpkgs.nixlore.dev>
In-Reply-To: <107281.rc560232403@nixpkgs.nixlore.dev>
References: <107281@nixpkgs.nixlore.dev> <107281.rc560232403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107281#discussion_r560301447
X-GitHub-Login: Mic92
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

@jonringer: is the current nixpkgs master version on purpose: `lib.version`?
"21.03.git.3a3da0950d5" or do we do the switch in 21.11 and not in 21.03?
