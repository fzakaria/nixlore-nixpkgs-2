From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/solanum: init
Date: Thu, 20 May 2021 23:35:58 +0000
Message-ID: <123828.rc636541306@nixpkgs.nixlore.dev>
In-Reply-To: <123828.patch.48c16e48aaaa@nixpkgs.nixlore.dev>
References: <123828@nixpkgs.nixlore.dev> <123828.patch.48c16e48aaaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123828#discussion_r636541306
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/solanum.nix b/nixos/modules/services/networking/solanum.nix
> @@ -0,0 +1,132 @@
> [...]
> +
> +      motd = mkOption {
> +        type = types.nullOr types.lines;
> +        default = null;
> +        description = ''
> +          Solanum MOTD text.
> +
> +          Solanum will read its MOTD from /etc/solanum/ircd.motd .

```suggestion
          Solanum will read its MOTD from <literal>/etc/solanum/ircd.motd</literal>.
```
