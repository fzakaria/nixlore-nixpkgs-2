From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfsprogs: 4.19 -> 5.10
Date: Fri, 25 Dec 2020 21:47:48 +0000
Message-ID: <107597.rc548914743@nixpkgs.nixlore.dev>
In-Reply-To: <107597.r558837828@nixpkgs.nixlore.dev>
References: <107597@nixpkgs.nixlore.dev> <107597.r558837828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107597#discussion_r548914743
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libinih/default.nix b/pkgs/development/libraries/libinih/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "benhoyt";
> +    repo = "inih";
> +    rev = "r${version}";
> +    sha256 = "0lsvm34zabvi1xlximybzvgc58zb90mm3b9babwxlqs05jy871m4";
> +  };
> +
> +  mesonFlags = [

Why did you remove `"-Dwith_INIReader=true"`?
