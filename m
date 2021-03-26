From: "dnr" <dnr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gphotos-sync: init at 2.14.2
Date: Fri, 26 Mar 2021 21:04:51 +0000
Message-ID: <116570.rc602585327@nixpkgs.nixlore.dev>
In-Reply-To: <116570.rc602453653@nixpkgs.nixlore.dev>
References: <116570@nixpkgs.nixlore.dev> <116570.rc602453653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116570#discussion_r602585327
X-GitHub-Login: dnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plum_py/default.nix b/pkgs/development/python-modules/plum_py/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchFromGitLab {
> +    owner = "dangass";
> +    repo = "plum";
> +    rev = "6a9ff863c0e9fa21f7b2230d25402155a5522e4b";
> +    sha256 = "1iv62yb704c61b0dvsmyp3j6xpbmay532g9ny4pw4zbg3l69vd5j";
> +  };
> +
> +  patchPhase = ''

Done
