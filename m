From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multus-cni: init at 3.7.1
Date: Sat, 08 May 2021 20:54:56 +0000
Message-ID: <122157.rc628795492@nixpkgs.nixlore.dev>
In-Reply-To: <122157.patch.caefe7c045ea@nixpkgs.nixlore.dev>
References: <122157@nixpkgs.nixlore.dev> <122157.patch.caefe7c045ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122157#discussion_r628795492
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/multus-cni/default.nix b/pkgs/applications/networking/cluster/multus-cni/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  '';
> +
> +  vendorSha256 = null;
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Multus CNI is a container network interface (CNI) plugin for Kubernetes that enables attaching multiple network interfaces to pods. ";
> +    homepage = https://github.com/k8snetworkplumbingwg/multus-cni;

```suggestion
    homepage = "https://github.com/k8snetworkplumbingwg/multus-cni";
```
