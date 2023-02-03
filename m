From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xeus: init at 3.0.5
Date: Fri, 03 Feb 2023 07:00:56 +0000
Message-ID: <212112.rc1095417239@nixpkgs.nixlore.dev>
In-Reply-To: <212112.patch.b74b3cb87088@nixpkgs.nixlore.dev>
References: <212112@nixpkgs.nixlore.dev> <212112.patch.b74b3cb87088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212112#discussion_r1095417239
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xeus/default.nix b/pkgs/development/libraries/xeus/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  pname = "xeus";
> +  version = "3.0.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "jupyter-xeus" ;
> +    repo = pname ;
> +    rev = version ;
> +    sha256 = "sha256-LeU4PJ1UKfGqkRKq0/Mn9gjwNmXCy0/2SbjWJrjlOyU=" ;

Something is still wrong with your editor (the empty space)?
