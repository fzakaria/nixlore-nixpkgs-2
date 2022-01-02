From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kube-linter: init at 0.2.5
Date: Sun, 02 Jan 2022 17:36:46 +0000
Message-ID: <149873.rc777236338@nixpkgs.nixlore.dev>
In-Reply-To: <149873.patch.1e674af07ccb@nixpkgs.nixlore.dev>
References: <149873@nixpkgs.nixlore.dev> <149873.patch.1e674af07ccb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149873#discussion_r777236338
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kube-linter/default.nix b/pkgs/development/tools/kube-linter/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  };
> +
> +  vendorSha256 = "xGghTP9thICOGIfc5VPJK06DeXfLiTckwa4nXv83/P8=";
> +
> +  runVend = false;
> +
> +  meta = with lib; {
> +    description = "KubeLinter analyzes Kubernetes YAML files and Helm charts and checks them against various best practices, with a focus on production readiness and security.";

```suggestion
    description = "A static analysis tool that checks Kubernetes YAML files and Helm charts";
```

Might also utilize `meta.longDescription`.
