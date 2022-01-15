From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackshades: 1.3.1 -> 2.4.7
Date: Sat, 15 Jan 2022 04:10:52 +0000
Message-ID: <140265.rc785268520@nixpkgs.nixlore.dev>
In-Reply-To: <140265.rc720882086@nixpkgs.nixlore.dev>
References: <140265@nixpkgs.nixlore.dev> <140265.rc720882086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140265#discussion_r785268520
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

Done!
