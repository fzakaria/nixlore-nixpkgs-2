From: "zeratax" <zeratax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srb2: init at 2.2.8
Date: Thu, 26 Nov 2020 23:36:47 +0000
Message-ID: <105087.rc531253854@nixpkgs.nixlore.dev>
In-Reply-To: <105087.rc531248374@nixpkgs.nixlore.dev>
References: <105087@nixpkgs.nixlore.dev> <105087.rc531248374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105087#discussion_r531253854
X-GitHub-Login: zeratax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/srb2/default.nix b/pkgs/games/srb2/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +  pname = "srb2";
> +  version = "2.28";
> +  assets_version = "2.2.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "STJr";
> +    repo = "SRB2";
> +    rev = "SRB2_release_${version}";

uhm I somehow must have changed the version number just before I commited, sorry about that...
