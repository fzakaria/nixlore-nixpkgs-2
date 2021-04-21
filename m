From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openrussian-cli: init at 1.0.0
Date: Wed, 21 Apr 2021 01:42:06 +0000
Message-ID: <120012.rc617143551@nixpkgs.nixlore.dev>
In-Reply-To: <120012.rc617141866@nixpkgs.nixlore.dev>
References: <120012@nixpkgs.nixlore.dev> <120012.rc617141866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120012#discussion_r617143551
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/openrussian-cli/default.nix b/pkgs/misc/openrussian-cli/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +      --prefix LUA_PATH ';' "$LUA_PATH" \
> +      --prefix LUA_CPATH ';' "$LUA_CPATH"
> +
> +    runHook postInstall
> +  '';
> +
> +  postInstall = ''
> +    installShellCompletion --bash --name openrussian ./openrussian-completion.bash

Fixed
