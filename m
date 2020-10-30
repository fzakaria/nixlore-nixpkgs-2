From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] among-sus: init at 2020-10-22
Date: Fri, 30 Oct 2020 20:23:11 +0000
Message-ID: <101384.rc515357466@nixpkgs.nixlore.dev>
In-Reply-To: <101384.rc513409323@nixpkgs.nixlore.dev>
References: <101384@nixpkgs.nixlore.dev> <101384.rc513409323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101384#discussion_r515357466
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/among-sus/default.nix b/pkgs/games/among-sus/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  patchPhase = ''
> +    sed -i 's/port = 1234/port = ${port}/g' main.c
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    mv among-sus $out/bin

Fixed
