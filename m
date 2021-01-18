From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kube-capacity: init at 0.5.1
Date: Mon, 18 Jan 2021 14:41:01 +0000
Message-ID: <99344.rc559612346@nixpkgs.nixlore.dev>
In-Reply-To: <99344.patch.d769ea7f8636@nixpkgs.nixlore.dev>
References: <99344@nixpkgs.nixlore.dev> <99344.patch.d769ea7f8636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99344#discussion_r559612346
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kube-capacity/default.nix b/pkgs/applications/networking/cluster/kube-capacity/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    description =
> +      "A simple CLI that provides an overview of the resource requests, limits, and utilization in a Kubernetes cluster";
> +    homepage = "https://github.com/robscott/kube-capacity";
> +    changelog =
> +      "https://github.com/robscott/kube-capacity/releases/tag/v${version}";

```suggestion
    description = "Simple CLI that provides an overview of the resource requests, limits, and utilization in a Kubernetes cluster";
    homepage = "https://github.com/robscott/kube-capacity";
    changelog = "https://github.com/robscott/kube-capacity/releases/tag/v${version}";
```
