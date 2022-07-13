From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/modules/flake/source-info: new module
Date: Wed, 13 Jul 2022 12:41:06 +0000
Message-ID: <179772.rc920030430@nixpkgs.nixlore.dev>
In-Reply-To: <179772.patch.a2ec1c5fca5f@nixpkgs.nixlore.dev>
References: <179772@nixpkgs.nixlore.dev> <179772.patch.a2ec1c5fca5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179772#discussion_r920030430
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/flake/source-info.nix b/nixos/modules/flake/source-info.nix
> @@ -0,0 +1,31 @@
> [...]
> +      description = ''
> +        The source information of a flake-based NixOS configuration.
> +        If set, the attribute <literal>configurationRevision</literal>
> +        will appear properly in the output of
> +        <literal>nixos-version --json</literal>.
> +
> +        Caution: Setting this option may result in unnecessary
> +        re-deployments if the flake repository changes but the

```suggestion
        boot loader entries or re-deployments if the flake repository changes but the
```
