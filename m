From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemacs: init at 0.3.3
Date: Tue, 16 Feb 2021 12:58:18 +0000
Message-ID: <113217.rc576803262@nixpkgs.nixlore.dev>
In-Reply-To: <113217.rc576602149@nixpkgs.nixlore.dev>
References: <113217@nixpkgs.nixlore.dev> <113217.rc576602149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113217#discussion_r576803262
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/qemacs/default.nix b/pkgs/applications/editors/qemacs/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    sha256 = "156z4wpj49i6j388yjird5qvrph7hz0grb4r44l4jf3q8imadyrg";
> +  };
> +
> +  buildInputs = [ xlibsWrapper libpng libXv ];
> +
> +  preInstall = ''
> +    mkdir -p $out/bin $out/man
> +    # make install aborts if these directories do not exist

Fixed in force-push. Thank you for all the lately reviews and merges!
