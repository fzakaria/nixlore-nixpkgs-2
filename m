From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.myjwt: init at 1.4.0
Date: Sun, 17 Jan 2021 16:30:28 +0000
Message-ID: <109645.rc559204919@nixpkgs.nixlore.dev>
In-Reply-To: <109645.patch.4fc83dc5f56e@nixpkgs.nixlore.dev>
References: <109645@nixpkgs.nixlore.dev> <109645.patch.4fc83dc5f56e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109645#discussion_r559204919
X-GitHub-Login: SuperSandro2000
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

This will probably be out of date by the next update. Maybe an patch so that we notice it easily?
