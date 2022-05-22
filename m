From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] activate-linux: init at unstable-2022-05-22
Date: Sun, 22 May 2022 16:01:10 +0000
Message-ID: <173391.rc878892331@nixpkgs.nixlore.dev>
In-Reply-To: <173391.patch.7af228f1b68a@nixpkgs.nixlore.dev>
References: <173391@nixpkgs.nixlore.dev> <173391.patch.7af228f1b68a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173391#discussion_r878892331
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/activate-linux/default.nix b/pkgs/applications/misc/activate-linux/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "MrGlockenspiel";
> +    repo = pname;
> +    rev = "18a6dc9771c568c557569ef680386d5d67f25e96";
> +    sha256 = "wYoCyWZqu/jgqAuNYdNr2bjpz4pFRTnAF7qF4BRs9GE=";
> +  };
> +
> +  makeFlags = [ "PREFIX=$(out)/" ];

You can remove the trailing slash in the prefix since https://github.com/MrGlockenspiel/activate-linux/pull/75 was merged.
