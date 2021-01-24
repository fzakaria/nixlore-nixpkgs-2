From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Sun, 24 Jan 2021 22:19:25 +0000
Message-ID: <109561.rc563394034@nixpkgs.nixlore.dev>
In-Reply-To: <109561.rc563367700@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev> <109561.rc563367700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#discussion_r563394034
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-dendrite.nix b/nixos/modules/services/misc/matrix-dendrite.nix
> @@ -0,0 +1,171 @@
> [...]
> +        };
> +        options.client_api = {
> +          registration_disabled = lib.mkOption {
> +            type = lib.types.bool;
> +            default = true;
> +            description = ''
> +              Whether to disable user registration to the server
> +              without the shared secret.

Ah well you'll have to use a different start script depending on if it's set to `null`
