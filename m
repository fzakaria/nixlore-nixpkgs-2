From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ledger-live-desktop: 2.16.0 -> 2.17.1
Date: Fri, 27 Nov 2020 10:31:36 +0000
Message-ID: <105130.rc531515117@nixpkgs.nixlore.dev>
In-Reply-To: <105130.patch.79c8fa4ac8c5@nixpkgs.nixlore.dev>
References: <105130@nixpkgs.nixlore.dev> <105130.patch.79c8fa4ac8c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105130#discussion_r531515117
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/ledger-live-desktop/default.nix b/pkgs/applications/blockchains/ledger-live-desktop/default.nix
> @@ -30,8 +30,7 @@ in appimageTools.wrapType2 rec {
> [...]
>      license = licenses.mit;
> -    maintainers = with maintainers; [ thedavidmeister nyanloutre RaghavSood ];
> +    maintainers = with maintainers; [ thedavidmeister nyanloutre RaghavSood th0rgal ];
>      platforms = [ "x86_64-linux" ];
>    };
> -}
> -
> +}

Please add the missing final new line back.
