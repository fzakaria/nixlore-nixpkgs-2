From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argocd-autopilot: init at 0.2.30
Date: Wed, 09 Mar 2022 23:27:19 +0000
Message-ID: <147388.rc823181598@nixpkgs.nixlore.dev>
In-Reply-To: <147388.patch.ed6c2f9d8489@nixpkgs.nixlore.dev>
References: <147388@nixpkgs.nixlore.dev> <147388.patch.ed6c2f9d8489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147388#discussion_r823181598
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/argocd-autopilot/default.nix b/pkgs/applications/networking/cluster/argocd-autopilot/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    let package_url = "github.com/argoproj-labs/argocd-autopilot/pkg/store"; in
> +    [
> +      "-s"
> +      "-w"
> +      "-X ${package_url}.binaryName=${pname}"
> +      "-X ${package_url}.version=v${version}"
> +      "-X ${package_url}.buildDate=unknown"
> +      "-X ${package_url}.gitCommit=${commit}"

Set it to unknown.
