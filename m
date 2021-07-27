From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nitter: init at unstable-2021-07-18
Date: Tue, 27 Jul 2021 07:09:10 +0000
Message-ID: <131255.rc677177695@nixpkgs.nixlore.dev>
In-Reply-To: <131255.rc676854497@nixpkgs.nixlore.dev>
References: <131255@nixpkgs.nixlore.dev> <131255.rc676854497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131255#discussion_r677177695
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nitter.nix b/nixos/modules/services/misc/nitter.nix
> @@ -0,0 +1,282 @@
> [...]
> +          example = 8000;
> +          description = "The port to listen on.";
> +        };
> +
> +        https = mkOption {
> +          type = types.bool;
> +          default = false;
> +          description = "Keep it disable to enable cookies when not using HTTPS.";

I added `Set secure attribute on cookies.` If you believe I should explain more, please reopen a conversation.
