From: "bobbbay" <bobbbay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/security/vault: init
Date: Thu, 06 Jan 2022 14:27:56 +0000
Message-ID: <129426.rc779584786@nixpkgs.nixlore.dev>
In-Reply-To: <129426.patch.6934a3f8d8d4@nixpkgs.nixlore.dev>
References: <129426@nixpkgs.nixlore.dev> <129426.patch.6934a3f8d8d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129426#discussion_r779584786
X-GitHub-Login: bobbbay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vault-agent.nix b/nixos/modules/services/security/vault-agent.nix
> @@ -0,0 +1,340 @@
> [...]
> +          description = "Type of the listener to use";
> +        };
> +
> +        address = mkOption {
> +          type = types.str;
> +          default = "127.0.0.1:8200";
> +          description = "Address of the listener to listen to";
> +        };

What happens if this address is invalid? An unreadable error might not be the best...
