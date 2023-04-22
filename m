From: "stehessel" <stehessel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helm-ls: init at 0.0.3
Date: Sat, 22 Apr 2023 21:18:42 +0000
Message-ID: <227150.rc1174465046@nixpkgs.nixlore.dev>
In-Reply-To: <227150.rc1174464875@nixpkgs.nixlore.dev>
References: <227150@nixpkgs.nixlore.dev> <227150.rc1174464875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227150#discussion_r1174465046
X-GitHub-Login: stehessel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/helm-ls/default.nix b/pkgs/development/tools/language-servers/helm-ls/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    "-s"
> +    "-w"
> +    "-X main.Version=${version}"
> +  ];
> +
> +  postInstall = ''
> +    mv $out/bin/helm-ls $out/bin/helm_ls
> +    installShellCompletion --cmd roxctl \

Ah crap, copy&pasted... Thanks for the catch, I'll create a fix.
