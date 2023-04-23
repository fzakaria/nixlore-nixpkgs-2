From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubecm: init at 0.22.1
Date: Sun, 23 Apr 2023 20:15:10 +0000
Message-ID: <227826.rc1174637342@nixpkgs.nixlore.dev>
In-Reply-To: <227826.patch.5fd3e4bfe9b2@nixpkgs.nixlore.dev>
References: <227826@nixpkgs.nixlore.dev> <227826.patch.5fd3e4bfe9b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227826#discussion_r1174637342
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubecm/default.nix b/pkgs/applications/networking/cluster/kubecm/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    hash = "sha256-stx+TQkodr4wWeghhklwhA7P0aotVC7gRh4lXeYhbls=";
> +  };
> +
> +  vendorHash = "sha256-GIKShSrKqIkmTYuOVkuIbJSHtuz2hiEIuId9TecKiY0=";
> +  ldflags = [ "-s" "-w" "-X github.com/sunny0826/kubecm/version.Version=${version}"];
> +
> +  meta = with lib; {
> +    description = "Manage your kubeconfig more easily.";

```suggestion
    description = "Manage your kubeconfig more easily";
```
