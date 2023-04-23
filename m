From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubexit: Init at 0.3.2
Date: Sun, 23 Apr 2023 16:12:27 +0000
Message-ID: <227447.rc1174606851@nixpkgs.nixlore.dev>
In-Reply-To: <227447.patch.a683a04ebe4c@nixpkgs.nixlore.dev>
References: <227447@nixpkgs.nixlore.dev> <227447.patch.a683a04ebe4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227447#discussion_r1174606851
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubexit/default.nix b/pkgs/applications/networking/cluster/kubexit/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-Kzom+/Xad6SI9czw4xvmTbJ+bNB9mF2oSq37IFn384U=";
> +  };
> +
> +  vendorHash = "sha256-RA3+S5Pad+4mNUgcZ2Z0K0FKA3Za5o1ko049GM4yQQ8=";
> +  ldflags = [ "-s" "-w" ];
> +  meta = with lib; {
> +    description = "Command supervisor for coordinated Kubernetes pod container termination.";

```suggestion
    description = "Command supervisor for coordinated Kubernetes pod container termination";
```
