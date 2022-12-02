From: "ghuntley" <ghuntley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headscale: make module conform with rfc42 and upstream (0.17.1) config.
Date: Fri, 02 Dec 2022 23:42:07 +0000
Message-ID: <203938.rc1038627356@nixpkgs.nixlore.dev>
In-Reply-To: <203938.patch.571780384a43@nixpkgs.nixlore.dev>
References: <203938@nixpkgs.nixlore.dev> <203938.patch.571780384a43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203938#discussion_r1038627356
X-GitHub-Login: ghuntley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/headscale/default.nix b/pkgs/servers/headscale/default.nix
> @@ -44,6 +45,6 @@ buildGoModule rec {
>        Headscale implements this coordination server.
>      '';
>      license = licenses.bsd3;
> -    maintainers = with maintainers; [ nkje jk kradalby ];
> +    maintainers = with maintainers; [ nkje jk kradalby misterio77 ];

```suggestion
    maintainers = with maintainers; [ nkje jk kradalby misterio77 ghuntley ];
```
