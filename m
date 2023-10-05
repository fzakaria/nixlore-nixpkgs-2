From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnupg: add agent.settings option
Date: Thu, 05 Oct 2023 22:19:55 +0000
Message-ID: <258347.rc1348054589@nixpkgs.nixlore.dev>
In-Reply-To: <258347.patch.f0a8e05a5d95@nixpkgs.nixlore.dev>
References: <258347@nixpkgs.nixlore.dev> <258347.patch.f0a8e05a5d95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258347#discussion_r1348054589
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gnupg.nix b/nixos/modules/programs/gnupg.nix
> @@ -82,6 +86,18 @@ in
> [...]
> +      type = agentSettingsFormat.type;
> +      default = { };
> +      example = {
> +        default-cache-ttl = 600;
> +      };
> +      description = lib.mdDoc ''
> +        Configuration for /etc/gnupg/gpg-agent.conf.
> +        See gpg-agent(1) for supported options.

```suggestion
        See {manpage}`gpg-agent(1)` for supported options.
```
Neat pick.
