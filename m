From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aliases.nix: remove out-dated note
Date: Tue, 05 Sep 2023 08:51:10 +0000
Message-ID: <252819.rc1315586581@nixpkgs.nixlore.dev>
In-Reply-To: <252819.rc1313527842@nixpkgs.nixlore.dev>
References: <252819@nixpkgs.nixlore.dev> <252819.rc1313527842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252819#discussion_r1315586581
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1933,7 +1933,6 @@ mapAliases ({
>    zinc = zincsearch; # Added 2023-05-28
>    zq = zed.overrideAttrs (old: { meta = old.meta // { mainProgram = "zq"; }; }); # Added 2023-02-06
>  
> -  # TODO(ekleog): add ‘wasm’ alias to ‘ocamlPackages.wasm’ after 19.03
>    # branch-off

True, but these two lines clearly form a phrase. Perhaps leave the `#` there?
