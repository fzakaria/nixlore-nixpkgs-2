From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonobuoy: 0.56.13 -> 0.56.14
Date: Sat, 24 Dec 2022 16:00:36 +0000
Message-ID: <207499.rc1056844096@nixpkgs.nixlore.dev>
In-Reply-To: <207499.rc1056806304@nixpkgs.nixlore.dev>
References: <207499@nixpkgs.nixlore.dev> <207499.rc1056806304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207499#discussion_r1056844096
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/sonobuoy/default.nix b/pkgs/applications/networking/cluster/sonobuoy/default.nix
> @@ -5,7 +5,7 @@ let rev = "5b97033257d0276c7b0d1b20412667a69d79261e";
>  in
>  buildGoModule rec {
>    pname = "sonobuoy";
> -  version = "0.56.13"; # Do not forget to update `rev` above
> +  version = "0.56.14"; # Do not forget to update `rev` above

Resolved in https://github.com/NixOS/nixpkgs/commit/79b2a5bb3a6131eb4e20b47c1c4a58717b516fec, feel free to re-draft this if r-ryantm force-pushes this and drops the change again (I believe one of the maintainers of this pkg is ["out until Jan 9"](https://github.com/saschagrunert)).

(Copy-paste from https://github.com/NixOS/nixpkgs/pull/199174#discussion_r1032567599: We really need a custom update script that can handle this :upside_down_face:)
