From: "beeb" <beeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] awsbck: init at 0.3.2
Date: Wed, 28 Jun 2023 17:13:34 +0000
Message-ID: <240312.rc1245532330@nixpkgs.nixlore.dev>
In-Reply-To: <240312.rc1245374183@nixpkgs.nixlore.dev>
References: <240312@nixpkgs.nixlore.dev> <240312.rc1245374183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240312#discussion_r1245532330
X-GitHub-Login: beeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/awsbck/default.nix b/pkgs/tools/backup/awsbck/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  pname = "awsbck";
> +  version = "0.3.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "beeb";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-4iFPHMCWKOfwqdjCLQqWHSs5SwXi+K2sQu75ecsolSs=";

Done! Sorry for the rebases and force pushes due to formatting shenanigans, finally got to the state I wanted.
