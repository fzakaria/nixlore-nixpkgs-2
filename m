From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackshades: 1.3.1 -> 2.4.7
Date: Mon, 04 Oct 2021 08:10:14 +0000
Message-ID: <140265.rc721132233@nixpkgs.nixlore.dev>
In-Reply-To: <140265.rc720882086@nixpkgs.nixlore.dev>
References: <140265@nixpkgs.nixlore.dev> <140265.rc720882086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140265#discussion_r721132233
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/blackshades/default.nix b/pkgs/games/blackshades/default.nix
> @@ -1,29 +1,25 @@
> [...]
>    pname = "blackshades";
> -  version = "1.3.1";
> +  version = "2.4.0";
>  
> -  src = fetchFromSourcehut {
> -    owner = "~cnx";
> -    repo = pname;
> +  src = fetchgit {

Should I try to add fetchgit fallback for it like fetchFromGithub?  I need to fetch the submodules here.
