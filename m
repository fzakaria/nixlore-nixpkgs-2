From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helmPlugins.helm-git: init at 0.10.0
Date: Tue, 19 Oct 2021 21:05:45 +0000
Message-ID: <141762.rc732243829@nixpkgs.nixlore.dev>
In-Reply-To: <141762.rc730292181@nixpkgs.nixlore.dev>
References: <141762@nixpkgs.nixlore.dev> <141762.rc730292181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141762#discussion_r732243829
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

Yeah, there are 228 other places where you need to copy the URL together to do simple research which is extra unnecessary reviewer and maintainer work.
