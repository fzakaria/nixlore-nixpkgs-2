From: "devhell" <devhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpufetch: init at 0.94
Date: Thu, 15 Apr 2021 13:42:16 +0000
Message-ID: <118411.rc614080751@nixpkgs.nixlore.dev>
In-Reply-To: <118411.rc610238211@nixpkgs.nixlore.dev>
References: <118411@nixpkgs.nixlore.dev> <118411.rc610238211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118411#discussion_r614080751
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/cpufetch/default.nix b/pkgs/tools/misc/cpufetch/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir $out
> +    install -Dm755 cpufetch   $out/usr/bin/cpufetch

Thanks, I wasn't sure if I should keep the upstream path or not.
