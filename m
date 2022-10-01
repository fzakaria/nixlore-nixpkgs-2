From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update liquidsoap and dependencies to 2.1.2
Date: Sat, 01 Oct 2022 15:38:14 +0000
Message-ID: <193518.rc985113593@nixpkgs.nixlore.dev>
In-Reply-To: <193518.rc984771810@nixpkgs.nixlore.dev>
References: <193518@nixpkgs.nixlore.dev> <193518.rc984771810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193518#discussion_r985113593
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/pcre/default.nix b/pkgs/development/ocaml-modules/pcre/default.nix
> @@ -2,15 +2,15 @@
> [...]
>    pname = "pcre";
> -  version = "7.4.6";
> +  version = "7.5.0";
>  
>    useDune2 = true;
>  
> -  minimalOCamlVersion = "4.08";
> +  minimalOCamlVersion = "4.12";

Thanks for your reply.

> Anyways, should I be bumping the version constraint for the library consumers as well in this case?

I think it’s fine.
