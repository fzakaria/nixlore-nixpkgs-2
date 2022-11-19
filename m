From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/grafana: documentation/warning improvements after #191768
Date: Sat, 19 Nov 2022 19:34:39 +0000
Message-ID: <199150.rc1027132895@nixpkgs.nixlore.dev>
In-Reply-To: <199150.patch.98cadbcf7004@nixpkgs.nixlore.dev>
References: <199150@nixpkgs.nixlore.dev> <199150.patch.98cadbcf7004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199150#discussion_r1027132895
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
> @@ -13,57 +13,96 @@ let
> [...]
> +    ${ln { src = muteTimingsFileOrDir;   dir = "alerting";    filename = "muteTimings"; }}
>    '';
>  
>    # Get a submodule without any embedded metadata:
>    _filter = x: filterAttrs (k: v: k != "_module") x;
>  
> +  # FIXME(@Ma27) remove before 23.05. This is just a helper-type
> +  # because `mkRenamedOptionMthere's there's odule` doesn't work if `foo.bar` is renamed

Looks like a weird paste happened here
