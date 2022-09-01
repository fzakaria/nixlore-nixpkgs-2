From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atmos: init at 1.4.28
Date: Thu, 01 Sep 2022 11:33:02 +0000
Message-ID: <189186.rc960540449@nixpkgs.nixlore.dev>
In-Reply-To: <189186.patch.9121f5b0f6be@nixpkgs.nixlore.dev>
References: <189186@nixpkgs.nixlore.dev> <189186.patch.9121f5b0f6be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189186#discussion_r960540449
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/atmos/default.nix b/pkgs/applications/networking/cluster/atmos/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://atmos.tools";
> +    changelog = "https://github.com/cloudposse/atmos/releases/tag/v${version}";
> +    description = "Universal Tool for DevOps and Cloud Automation (works with terraform, helm, helmfile, etc)";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ jk ];

```suggestion
    maintainers = with maintainers; [ ];
```

Please don't sign me up as maintainer :joy:

Looks like you'll need to add yourself to the maintainers list. please do this in a separate commit as explained in CONTRIBUTING.md
