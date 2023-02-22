From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/k3s: Add environmentFile as an option for configuring
Date: Wed, 22 Feb 2023 11:34:56 +0000
Message-ID: <214834.rc1114203775@nixpkgs.nixlore.dev>
In-Reply-To: <214834.patch.b303e3e22cb5@nixpkgs.nixlore.dev>
References: <214834@nixpkgs.nixlore.dev> <214834.patch.b303e3e22cb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214834#discussion_r1114203775
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -256,3 +256,5 @@ In addition to numerous new and upgraded packages, this release has the followin
>  - The option `services.nomad.extraSettingsPlugins` has been fixed to allow more than one plugin in the path.
>  
>  - The option `services.prometheus.exporters.pihole.interval` does not exist anymore and has been removed.
> +
> +- `k3s` can now be configured with an EnvironmentFile for it's systemd service, allowing secrets to be provided without ending up in the Nix Store.

Little typo

```suggestion
- `k3s` can now be configured with an EnvironmentFile for its systemd service, allowing secrets to be provided without ending up in the Nix Store.
```
