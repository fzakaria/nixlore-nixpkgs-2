From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] environment.shellAliases: document default
Date: Tue, 06 Jun 2023 08:22:10 +0000
Message-ID: <235865.rc1219160816@nixpkgs.nixlore.dev>
In-Reply-To: <235865.patch.53dec9f0a89f@nixpkgs.nixlore.dev>
References: <235865@nixpkgs.nixlore.dev> <235865.patch.53dec9f0a89f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235865#discussion_r1219160816
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/shells-environment.nix b/nixos/modules/config/shells-environment.nix
> @@ -115,6 +115,11 @@ in
>          aliases are added to all users' shells.
>          Aliases mapped to `null` are ignored.
>        '';
> +      default = {

```suggestion
      defaultText = {
```
