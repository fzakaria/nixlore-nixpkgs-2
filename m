From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kiwix: fix and update
Date: Sun, 28 Mar 2021 06:09:37 +0000
Message-ID: <117851.rc602837150@nixpkgs.nixlore.dev>
In-Reply-To: <117851.patch.cbac34be889e@nixpkgs.nixlore.dev>
References: <117851@nixpkgs.nixlore.dev> <117851.patch.cbac34be889e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117851#discussion_r602837150
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kiwix/default.nix b/pkgs/applications/misc/kiwix/default.nix
> @@ -1,109 +1,50 @@
> [...]
> +      --prefix PATH : ${lib.makeBinPath [ aria2 ]}
>    '';
>  
> -  meta = {
> +  meta = with lib; {
>      description = "An offline reader for Web content";
>      homepage = "https://kiwix.org";
>      license = licenses.gpl3;

gpl3Only or gpl3Plus?
