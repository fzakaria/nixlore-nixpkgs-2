From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubectl-gadget: init at 0.14.0
Date: Mon, 20 Mar 2023 14:59:13 +0000
Message-ID: <222164.rc1142253915@nixpkgs.nixlore.dev>
In-Reply-To: <222164.patch.94c11d33343d@nixpkgs.nixlore.dev>
References: <222164@nixpkgs.nixlore.dev> <222164.patch.94c11d33343d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222164#discussion_r1142253915
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubectl-gadget/default.nix b/pkgs/applications/networking/cluster/kubectl-gadget/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  subPackages = [ "cmd/kubectl-gadget" ];
> +
> +  meta = with lib; {
> +    description = "A collection of gadgets for troubleshooting Kubernetes applications using eBPF";
> +    homepage = "https://inspektor-gadget.io";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ kranuarg7 ];

Typo:

```suggestion
    maintainers = with maintainers; [ kranurag7 ];
```
