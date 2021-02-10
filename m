From: "anmonteiro" <anmonteiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos/kubernetes: add extraSANs to kubelet TLS cert.
Date: Wed, 10 Feb 2021 20:17:01 +0000
Message-ID: <104408.rc574046647@nixpkgs.nixlore.dev>
In-Reply-To: <104408@nixpkgs.nixlore.dev>
References: <104408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104408#discussion_r574046647
X-GitHub-Login: anmonteiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/kubelet.nix b/nixos/modules/services/cluster/kubernetes/kubelet.nix
> @@ -79,6 +79,12 @@ in
>        type = str;
>      };
>  
> +    extraSANs = mkOption {
> +      description = "Extra x509 Subject Alternative Names to be added to the kubelet tls cert.";
> +      default = [];
> +      type = listOf str;

can you add an `example`, please? like I did in https://github.com/NixOS/nixpkgs/pull/74094
