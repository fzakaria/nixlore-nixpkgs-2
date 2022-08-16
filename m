From: "juboba" <juboba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smug: 0.2.7 -> 0.3.2
Date: Tue, 16 Aug 2022 08:08:40 +0000
Message-ID: <183854.rc946463296@nixpkgs.nixlore.dev>
In-Reply-To: <183854.patch.bdd963f323db@nixpkgs.nixlore.dev>
References: <183854@nixpkgs.nixlore.dev> <183854.patch.bdd963f323db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183854#discussion_r946463296
X-GitHub-Login: juboba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/smug/default.nix b/pkgs/tools/misc/smug/default.nix
> @@ -2,25 +2,26 @@
> [...]
>  
>    nativeBuildInputs = [ installShellFiles ];
>  
>    ldflags = [ "-s" "-w" "-X=main.version=${version}" ];
>  
>    postInstall = ''
>      installManPage ./man/man1/smug.1
> +    installShellCompletion completion/smug.{bash,fish}

Thanks @marsam!
