From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] alan: init at 3.0beta8
Date: Sun, 17 Apr 2022 22:36:15 +0000
Message-ID: <164982.rc851811569@nixpkgs.nixlore.dev>
In-Reply-To: <164982.rc835881545@nixpkgs.nixlore.dev>
References: <164982@nixpkgs.nixlore.dev> <164982.rc835881545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164982#discussion_r851811569
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/alan2/default.nix b/pkgs/development/compilers/alan2/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  name = "${pname}-${version}";
> +  inherit pname version;
> +
> +  src = fetchFromGitHub {
> +    owner = "alan-if";
> +    repo = "alan";
> +    rev = "62c01513a74a52b9d3684dbfdb956202db2ae37e";

> It's currently in a pull request and can be fetched

GitHub allows fetching every commit of every fork. Just change the owner to your fork and everything is fine.
