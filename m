From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tektoncd-cli: 0.18.0 -> 0.19.0
Date: Tue, 08 Jun 2021 21:29:49 +0000
Message-ID: <126256.rc647806828@nixpkgs.nixlore.dev>
In-Reply-To: <126256.patch.8c3fbc315db2@nixpkgs.nixlore.dev>
References: <126256@nixpkgs.nixlore.dev> <126256.patch.8c3fbc315db2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126256#discussion_r647806828
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/tektoncd-cli/default.nix b/pkgs/applications/networking/cluster/tektoncd-cli/default.nix
> @@ -43,7 +43,8 @@ buildGoModule rec {
>    installCheckPhase = ''
>      runHook preInstallCheck
>      $out/bin/tkn --help
> -    $out/bin/tkn version | grep "Client version: ${version}"
> +    # New tkn version functionality outputs empty #1389

Could you give a full link to the issue? It's not necessarily clear to people whether this is a reference to a nixpkgs issue or the packages (I know it's the latter because I looked it up)
