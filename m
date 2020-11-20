From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shellhub-agent: Add service and package expressions
Date: Fri, 20 Nov 2020 23:18:32 +0000
Message-ID: <104419.rc528020231@nixpkgs.nixlore.dev>
In-Reply-To: <104419.patch.06edbabe06c4@nixpkgs.nixlore.dev>
References: <104419@nixpkgs.nixlore.dev> <104419.patch.06edbabe06c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104419#discussion_r528020231
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/shellhub-agent.nix b/nixos/modules/services/networking/shellhub-agent.nix
> @@ -0,0 +1,88 @@
> [...]
> +      environment.TENANT_ID = cfg.tenantId;
> +
> +      serviceConfig = {
> +        Restart = "on-failure";
> +        ExecStart = "${pkgs.shellhub-agent}/bin/agent";
> +      };
> +
> +    };

```suggestion
      };
    };
```
