From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fatcat: init at 1.1.1
Date: Mon, 10 Jul 2023 08:01:15 +0000
Message-ID: <220480.rc1257870833@nixpkgs.nixlore.dev>
In-Reply-To: <220480.rc1254918843@nixpkgs.nixlore.dev>
References: <220480@nixpkgs.nixlore.dev> <220480.rc1254918843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220480#discussion_r1257870833
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/fatcat/default.nix b/pkgs/development/tools/fatcat/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Gregwar";
> +    repo = "fatcat";
> +    rev = "v${version}";
> +    hash = "sha256-/iGNVP7Bz/UZAR+dFxAKMKM9jm07h0x0F3VGpdxlHdk=";
> +  };
> +
> +  buildInputs = [

👍
