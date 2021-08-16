From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cilium-cli: init at 0.8.6
Date: Mon, 16 Aug 2021 16:13:37 +0000
Message-ID: <133620.rc689673607@nixpkgs.nixlore.dev>
In-Reply-To: <133620.patch.502d26f90b34@nixpkgs.nixlore.dev>
References: <133620@nixpkgs.nixlore.dev> <133620.patch.502d26f90b34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133620#discussion_r689673607
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/cilium/default.nix b/pkgs/applications/networking/cluster/cilium/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  vendorSha256 = null;
> +
> +  meta = with lib; {
> +    description = "CLI to install, manage & troubleshoot Kubernetes clusters running Cilium";
> +    license = licenses.asl20;
> +    homepage = "https://www.cilium.io/";
> +    maintainers = with maintainers; [ humancalico ];
> +  };

```suggestion
    mainProgram = "cilium";
  };
```
