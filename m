From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/webhook: add support for a webhook service option
Date: Mon, 12 Dec 2022 00:32:53 +0000
Message-ID: <205636.rc1045326696@nixpkgs.nixlore.dev>
In-Reply-To: <205636.patch.e8e932bc8071@nixpkgs.nixlore.dev>
References: <205636@nixpkgs.nixlore.dev> <205636.patch.e8e932bc8071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205636#discussion_r1045326696
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/webhook.nix b/nixos/modules/services/networking/webhook.nix
> @@ -0,0 +1,189 @@
> [...]
> +          Webhook package to use.
> +        '';
> +      };
> +      user = mkOption {
> +        type = types.str;
> +        default = defaultUser;
> +        description = mdDoc ''
> +          Webhook will be run under this user (user will be created if it doesn't exist. This can be your user name).

```suggestion
          Webhook will be run under this user.
          
          This user will be created if the username is the default, `webhook`.
```
