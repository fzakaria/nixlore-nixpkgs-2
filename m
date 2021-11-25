From: "jakobneufeld" <jakobneufeld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nux: init at 0.1.4
Date: Thu, 25 Nov 2021 21:07:02 +0000
Message-ID: <147021.rc757126623@nixpkgs.nixlore.dev>
In-Reply-To: <147021.rc757122130@nixpkgs.nixlore.dev>
References: <147021@nixpkgs.nixlore.dev> <147021.rc757122130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147021#discussion_r757126623
X-GitHub-Login: jakobneufeld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nux/default.nix b/pkgs/tools/misc/nux/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  preFixup = ''
> +    installManPage $releaseDir/build/nux-*/out/nux.1
> +    installShellCompletion $releaseDir/build/nux-*/out/nux.{bash,fish}
> +    installShellCompletion $releaseDir/build/nux-*/out/_nux
> +
> +  '';
> +  nativeBuildInputs = [ asciidoctor installShellFiles ];
> +  buildInputs = [ pkg-config ];

I will do this. Question, @Artturin, what is buildInputs for?
