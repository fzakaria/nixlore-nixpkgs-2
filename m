From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdlpop: init at 1.21
Date: Mon, 29 Mar 2021 14:34:42 +0000
Message-ID: <109146.rc603347622@nixpkgs.nixlore.dev>
In-Reply-To: <109146.patch.7d927c544869@nixpkgs.nixlore.dev>
References: <109146@nixpkgs.nixlore.dev> <109146.patch.7d927c544869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109146#discussion_r603347622
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/sdlpop/default.nix b/pkgs/games/sdlpop/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  # (2) The working directory is writable, so save and quicksave files can be created.
> +  # Our solution is to ensure that ~/.local/share/sdlpop is the working
> +  # directory, symlinking the data files into it. This is the task of the
> +  # prince.sh wrapper.
> +
> +  installPhase = ''
> +    runHook preInstall
> +    # not needed for this build, but to be a good citizen (users might override preInstall)

Unneeded comment.
