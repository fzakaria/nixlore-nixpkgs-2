From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idris2: init at version 0.2.0-840e020
Date: Sat, 23 May 2020 07:14:01 +0000
Message-ID: <88645.rc429522071@nixpkgs.nixlore.dev>
In-Reply-To: <88645.patch.074c9cbe1cd4@nixpkgs.nixlore.dev>
References: <88645@nixpkgs.nixlore.dev> <88645.patch.074c9cbe1cd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88645#discussion_r429522071
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/idris2/default.nix b/pkgs/development/compilers/idris2/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  '';
> +
> +  src = fetchFromGitHub {
> +    owner = "idris-lang";
> +    repo = "Idris2";
> +    rev = "840e020d8ccc332135e86f855ad78053ca15d603";
> +    sha256 = "1l6pdjiglwd13pf56xwzbjzyyxgz48ypfggjgsgqk2w57rmbfy90";
> +  };

It is quite common to put the src after name and version, but not a written rule.
