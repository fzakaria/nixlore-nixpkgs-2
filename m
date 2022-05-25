From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] okteto: init at 2.3.1
Date: Wed, 25 May 2022 21:39:41 +0000
Message-ID: <171205.rc882137259@nixpkgs.nixlore.dev>
In-Reply-To: <171205.patch.bbf24b73054f@nixpkgs.nixlore.dev>
References: <171205@nixpkgs.nixlore.dev> <171205.patch.bbf24b73054f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171205#discussion_r882137259
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/okteto/default.nix b/pkgs/development/tools/okteto/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    owner = "okteto";
> +    repo = "okteto";
> +    rev = version;
> +    sha256 = "sha256-4Ky2pRpOYtfeEvGu5chfHKogAN5nmEN3sgaeHJhe+3w=";
> +  };
> +
> +  postPatch = ''
> +    # Disable some tests

Please comment why and not what is done.
