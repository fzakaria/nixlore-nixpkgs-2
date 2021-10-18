From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helmPlugins.helm-git: init at 0.10.0
Date: Mon, 18 Oct 2021 13:43:56 +0000
Message-ID: <141762.rc730936492@nixpkgs.nixlore.dev>
In-Reply-To: <141762.rc730292181@nixpkgs.nixlore.dev>
References: <141762@nixpkgs.nixlore.dev> <141762.rc730292181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141762#discussion_r730936492
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/plugins/helm-git.nix b/pkgs/applications/networking/cluster/helm/plugins/helm-git.nix
> @@ -0,0 +1,46 @@
> [...]
> +        --prefix PATH : ${lib.makeBinPath [ coreutils findutils git gnugrep gnused ]}
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "The Helm downloader plugin that provides GIT protocol support";
> +    inherit (src.meta) homepage;

My browser can't eval nix and opening the homepage involves copying multiple things together. If I want to double check things to not write comments that can be solved by looking at the code it should be very easy to get to the repo.
