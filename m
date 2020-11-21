From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shellhub-agent: Add service and package expressions
Date: Sat, 21 Nov 2020 00:29:35 +0000
Message-ID: <104419.rc528037724@nixpkgs.nixlore.dev>
In-Reply-To: <104419.rc528021007@nixpkgs.nixlore.dev>
References: <104419@nixpkgs.nixlore.dev> <104419.rc528021007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104419#discussion_r528037724
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/shellhub-agent.nix b/nixos/modules/services/networking/shellhub-agent.nix
> @@ -0,0 +1,88 @@
> [...]
> +        description = ''
> +          Server address of ShellHub Gateway to connect.
> +        '';
> +      };
> +
> +      privateKey = mkOption {
> +        type = types.path;
> +        default = "/var/lib/shellhub-agent/private.key";

If there is a better way to do that, I am keen to learn and adapt.
