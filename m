From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-machete: switch to github version to enable tests
Date: Wed, 22 Sep 2021 22:18:41 +0000
Message-ID: <139021.rc714349988@nixpkgs.nixlore.dev>
In-Reply-To: <139021.patch.69b52d2bdf66@nixpkgs.nixlore.dev>
References: <139021@nixpkgs.nixlore.dev> <139021.patch.69b52d2bdf66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139021#discussion_r714349988
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-machete/default.nix b/pkgs/applications/version-management/git-and-tools/git-machete/default.nix
> @@ -1,26 +1,36 @@
> [...]
> +    stestr run
> +  '';
>  
>    postInstall = ''
> -      installShellCompletion --bash --name git-machete completion/git-machete.completion.bash
> -      installShellCompletion --zsh --name _git-machete completion/git-machete.completion.zsh
> +    installShellCompletion --bash --name git-machete completion/git-machete.completion.bash
> +    installShellCompletion --zsh --name _git-machete completion/git-machete.completion.zsh

There's an `_` in git-machete, is this expected?
