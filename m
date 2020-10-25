From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: 3.4.1 -> 3.6.0
Date: Sun, 25 Oct 2020 13:11:28 +0000
Message-ID: <101628.rc511595481@nixpkgs.nixlore.dev>
In-Reply-To: <101628.patch.680df517d75c@nixpkgs.nixlore.dev>
References: <101628@nixpkgs.nixlore.dev> <101628.patch.680df517d75c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101628#discussion_r511595481
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/code-server/default.nix b/pkgs/servers/code-server/default.nix
> @@ -12,17 +12,31 @@ let
>  
>  in stdenv.mkDerivation rec {
>    pname = "code-server";
> -  version = "3.4.1";
> -  commit = "d3773c11f147bdd7a4f5acfefdee23c26f069e76";
> +  version = "3.6.0";

and line 21: The version number probably shouldn't be define in two places. I think we can safely move it in the let.
