From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cert-manager-ctl: init 1.7.1
Date: Fri, 04 Feb 2022 22:11:26 +0000
Message-ID: <156599.rc799847964@nixpkgs.nixlore.dev>
In-Reply-To: <156599.rc798958601@nixpkgs.nixlore.dev>
References: <156599@nixpkgs.nixlore.dev> <156599.rc798958601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156599#discussion_r799847964
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/cmctl/default.nix b/pkgs/applications/networking/cluster/cmctl/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +      --bash <($out/bin/cmctl completion bash) \
> +      --fish <($out/bin/cmctl completion fish) \
> +      --zsh <($out/bin/cmctl completion zsh)
> +  '';
> +
> +  meta = with lib; {
> +    description = "A CLI tool for managing Cert-Manager service on Kubernetes clusters";
> +    downloadPage = "https://github.com/jetstack/cert-manager";

Done
