From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cert-manager-ctl: init 1.7.1
Date: Thu, 03 Feb 2022 20:52:18 +0000
Message-ID: <156599.rc798958601@nixpkgs.nixlore.dev>
In-Reply-To: <156599.patch.21551755db57@nixpkgs.nixlore.dev>
References: <156599@nixpkgs.nixlore.dev> <156599.patch.21551755db57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156599#discussion_r798958601
X-GitHub-Login: zowoq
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

```suggestion
    downloadPage = "https://github.com/cert-manager/cert-manager";
```
