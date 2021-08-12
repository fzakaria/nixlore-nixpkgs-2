From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add version 3.2.169 of jx
Date: Thu, 12 Aug 2021 09:17:04 +0000
Message-ID: <131664.rc687537202@nixpkgs.nixlore.dev>
In-Reply-To: <131664.patch.be52aded70c7@nixpkgs.nixlore.dev>
References: <131664@nixpkgs.nixlore.dev> <131664.patch.be52aded70c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131664#discussion_r687537202
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/jx/jx.nix b/pkgs/applications/networking/cluster/jx/jx.nix
> @@ -0,0 +1,42 @@
> [...]
> +        longDescription = ''
> +          Jenkins X provides automated CI+CD for Kubernetes with Preview
> +          Environments on Pull Requests using Jenkins, Knative Build, Prow,
> +          Skaffold and Helm.
> +        '';
> +        license = licenses.asl20 ;
> +        maintainers = with maintainers; [ kalbasit ];
> +        platforms = platforms.linux ++ platforms.darwin;

```suggestion
```
buildGoModule defaults to this.
