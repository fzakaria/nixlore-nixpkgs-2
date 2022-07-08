From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-node-shell: init at 1.6.0
Date: Fri, 08 Jul 2022 10:13:28 +0000
Message-ID: <180670.rc916674988@nixpkgs.nixlore.dev>
In-Reply-To: <180670.patch.8ee452b03a00@nixpkgs.nixlore.dev>
References: <180670@nixpkgs.nixlore.dev> <180670.patch.8ee452b03a00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180670#discussion_r916674988
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubectl-node-shell/default.nix b/pkgs/applications/networking/cluster/kubectl-node-shell/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  };
> +
> +  installPhase = ''
> +    install -m755 ./kubectl-node_shell -D $out/bin/kubectl-node_shell
> +  '';
> +
> +  meta = with lib; {
> +    description = "Exec into node via kubectl ";

```suggestion
    description = "Exec into node via kubectl";
```
