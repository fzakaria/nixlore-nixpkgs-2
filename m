From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tektoncd-cli: 0.18.0 -> 0.19.0
Date: Tue, 08 Jun 2021 22:12:51 +0000
Message-ID: <126256.rc647830756@nixpkgs.nixlore.dev>
In-Reply-To: <126256.rc647806828@nixpkgs.nixlore.dev>
References: <126256@nixpkgs.nixlore.dev> <126256.rc647806828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126256#discussion_r647830756
X-GitHub-Login: 06kellyjac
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

Ah shoot, yeah I can fix that tomorrow
