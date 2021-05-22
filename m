From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mjolnir: init at 1.1.20, nixos/mjolnir: init, nixos/pantalaimon: init
Date: Sat, 22 May 2021 03:21:20 +0000
Message-ID: <123896.rc637346306@nixpkgs.nixlore.dev>
In-Reply-To: <123896.r666146475@nixpkgs.nixlore.dev>
References: <123896@nixpkgs.nixlore.dev> <123896.r666146475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123896#discussion_r637346306
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mjolnir.nix b/nixos/modules/services/misc/mjolnir.nix
> @@ -0,0 +1,438 @@
> [...]
> +
> +          minutesBeforeTrusting = mkOption {
> +            type = types.int;
> +            default = 20;
> +            description = ''
> +              How long after a user joins the server should the bot monitor their messages.  After
> +              this time, users can say words from the wordlist without being banned automatically.
> +              Set to zero to disable (users will always be banned if they say a bad word)

Missing period.
