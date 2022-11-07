From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbctl: supported platforms are unix derivatives at the moment
Date: Mon, 07 Nov 2022 01:58:33 +0000
Message-ID: <199920.rc1014945300@nixpkgs.nixlore.dev>
In-Reply-To: <199920.rc1014937947@nixpkgs.nixlore.dev>
References: <199920@nixpkgs.nixlore.dev> <199920.rc1014937947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199920#discussion_r1014945300
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sbctl/default.nix b/pkgs/tools/security/sbctl/default.nix
> @@ -41,5 +41,8 @@ buildGoModule rec {
>      homepage = "https://github.com/Foxboron/sbctl";
>      license = licenses.mit;
>      maintainers = with maintainers; [ raitobezarius ];
> +    # go-uefi do not support darwin at the moment:
> +    # see upstream on https://github.com/Foxboron/go-uefi/issues/13
> +    platforms = platforms.unix;

Thanks for the clarification
