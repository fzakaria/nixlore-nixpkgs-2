From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flirc: init at 3.24.3
Date: Fri, 22 Oct 2021 00:21:17 +0000
Message-ID: <142433.rc734129366@nixpkgs.nixlore.dev>
In-Reply-To: <142433.rc733685212@nixpkgs.nixlore.dev>
References: <142433@nixpkgs.nixlore.dev> <142433.rc733685212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142433#discussion_r734129366
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/flirc/default.nix b/pkgs/applications/video/flirc/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  # udev rules don't appear in the official package
> +  # https://flirc.gitbooks.io/flirc-instructions/content/linux.html
> +  installPhase = ''
> +    install -D -t $out/bin/ Flirc flirc_util
> +    install -D ${./99-flirc.rules} $out/lib/udev/rules.d/99-flirc.rules
> +  '';
> +}

I wrote one... what happened there? :thinking:
