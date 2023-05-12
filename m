From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtx: init at 1.30.5
Date: Fri, 12 May 2023 20:33:09 +0000
Message-ID: <218450.rc1192771419@nixpkgs.nixlore.dev>
In-Reply-To: <218450.rc1134489169@nixpkgs.nixlore.dev>
References: <218450@nixpkgs.nixlore.dev> <218450.rc1134489169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218450#discussion_r1192771419
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/rtx/default.nix b/pkgs/tools/misc/rtx/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  postInstall = ''
> +    installManPage ./man/man1/rtx.1
> +    installShellCompletion \
> +      ./completions/rtx.{bash,fish} \
> +      --zsh ./completions/_rtx
> +  '';
> +
> +  passthru.updateScript = ./update.sh;

probably you're right, I removed the update script
