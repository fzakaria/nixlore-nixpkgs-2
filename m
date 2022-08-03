From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blindelephant: init at 7
Date: Wed, 03 Aug 2022 20:40:29 +0000
Message-ID: <184807.rc937119282@nixpkgs.nixlore.dev>
In-Reply-To: <184807.rc937116827@nixpkgs.nixlore.dev>
References: <184807@nixpkgs.nixlore.dev> <184807.rc937116827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184807#discussion_r937119282
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/blindelephant/default.nix b/pkgs/tools/security/blindelephant/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  src = fetchsvn {
> +    url = "svn://svn.code.sf.net/p/blindelephant/code/";
> +    rev = version;
> +    sha256 = "0ji5dk47643mdhkg05g9mwh6pnjqms71f5lng6wjhjr4v5h57hiz";
> +  };
> +
> +  preConfigure = ''

Tested it and it works, thanks!
