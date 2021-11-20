From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubecolor: init at 0.0.20
Date: Sat, 20 Nov 2021 13:14:32 +0000
Message-ID: <146742.rc753674205@nixpkgs.nixlore.dev>
In-Reply-To: <146742.patch.aa873349431f@nixpkgs.nixlore.dev>
References: <146742@nixpkgs.nixlore.dev> <146742.patch.aa873349431f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146742#discussion_r753674205
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubecolor/default.nix b/pkgs/applications/networking/cluster/kubecolor/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    rev = version;
> +    sha256 = "sha256-bKHEp9AxH1CcObhNzD3BkNOdyWZu7JrEdsXpo49wEcI=";
> +  };
> +
> +  vendorSha256 = "sha256-C1K7iEugA4HBLthcOI7EZ6H4YHW6el8X6FjVN1BeJR0=";
> +
> +  meta = with lib; {
> +    description = "colorizes kubectl output";

```suggestion
    description = "Colorizes kubectl output";
```
