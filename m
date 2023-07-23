From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] timoni: init at 0.10.0
Date: Sun, 23 Jul 2023 21:18:14 +0000
Message-ID: <244441.rc1271559157@nixpkgs.nixlore.dev>
In-Reply-To: <244441.patch.83c185b899ca@nixpkgs.nixlore.dev>
References: <244441@nixpkgs.nixlore.dev> <244441.patch.83c185b899ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244441#discussion_r1271559157
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/timoni/default.nix b/pkgs/applications/networking/cluster/timoni/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    --fish <($out/bin/timoni completion fish) \
> +    --zsh <($out/bin/timoni completion zsh)
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://timoni.sh";
> +    changelog = "https://github.com/stefanprodan/timoni/releases/tag/${src.rev}";
> +    description = "Timoni is a package manager for Kubernetes, powered by CUE and inspired by Helm.";

```suggestion
    description = "A package manager for Kubernetes, powered by CUE and inspired by Helm";
```

See https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
