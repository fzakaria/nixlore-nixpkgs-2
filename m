From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Networkd containers
Date: Wed, 05 Jan 2022 17:55:11 +0000
Message-ID: <140669.rc779023495@nixpkgs.nixlore.dev>
In-Reply-To: <140669.patch.d09cddd6d02c@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev> <140669.patch.d09cddd6d02c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669#discussion_r779023495
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containers-next/default.nix b/nixos/modules/virtualisation/containers-next/default.nix
> @@ -0,0 +1,570 @@
> [...]
> +              default = "dynamic";
> +              description = ''
> +                Decide whether to <emphasis>restart</emphasis> or <emphasis>reload</emphasis>
> +                the container during activation.
> +
> +                <literal>dynamic</literal> checks whether the <filename>.nspawn</filename>-unit
> +                has changed (apart from the init-script) and if that's the case, it will be
> +                rebooted, otherwise a restart will happen.

```suggestion
                restarted, otherwise a reload will happen.
```
?
