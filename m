From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sumneko-lua-language-server: init at 1.11.2
Date: Fri, 01 Jan 2021 04:51:00 +0000
Message-ID: <108093.rc550730872@nixpkgs.nixlore.dev>
In-Reply-To: <108093.rc550730518@nixpkgs.nixlore.dev>
References: <108093@nixpkgs.nixlore.dev> <108093.rc550730518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108093#discussion_r550730872
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sumneko-lua-language-server/default.nix b/pkgs/development/tools/sumneko-lua-language-server/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    ninja
> +    makeWrapper
> +  ];
> +
> +  patches = [
> +    ./sumneko_home_expansion.patch

No, I don't know that this can be upstreamed. I'm in correspondence with the author about it
