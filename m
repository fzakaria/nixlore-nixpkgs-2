From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.myjwt: init at 1.4.0
Date: Fri, 22 Jan 2021 17:56:22 +0000
Message-ID: <109645.rc562805190@nixpkgs.nixlore.dev>
In-Reply-To: <109645.rc559204919@nixpkgs.nixlore.dev>
References: <109645@nixpkgs.nixlore.dev> <109645.rc559204919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109645#discussion_r562805190
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/myjwt/default.nix b/pkgs/development/python-modules/myjwt/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    rev = version;
> +    sha256 = "1n3lvdrzp6wbbcygjwa7xar2jnhjnrz7a9khmn2phhkkngxm5rc4";
> +  };
> +
> +  # This is a work-around for possible release mismatches and to 
> +  # not block other packages from building
> +  postPatch = ''
> +    substituteInPlace requirements.txt \

Changed to use a patch to remove the pinning
