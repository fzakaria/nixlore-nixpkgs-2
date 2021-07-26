From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nitter: init at unstable-2021-07-18
Date: Mon, 26 Jul 2021 18:43:13 +0000
Message-ID: <131255.rc676854497@nixpkgs.nixlore.dev>
In-Reply-To: <131255.patch.534dbcb28f65@nixpkgs.nixlore.dev>
References: <131255@nixpkgs.nixlore.dev> <131255.patch.534dbcb28f65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131255#discussion_r676854497
X-GitHub-Login: symphorien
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

Can you add a sentence describing what it does, and not only when to disable it? Also enable -> enabled.
