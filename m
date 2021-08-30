From: "malte-v" <malte-v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/soju: add module
Date: Mon, 30 Aug 2021 14:29:58 +0000
Message-ID: <125687.rc698538209@nixpkgs.nixlore.dev>
In-Reply-To: <125687.rc645914828@nixpkgs.nixlore.dev>
References: <125687@nixpkgs.nixlore.dev> <125687.rc645914828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125687#discussion_r698538209
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/soju.nix b/nixos/modules/services/networking/soju.nix
> @@ -0,0 +1,126 @@
> [...]
> +
> +    databasePath = mkOption {
> +      type = types.path;
> +      default = "/var/lib/soju/soju.db";
> +      description = "Path to the SQLite database.";
> +    };
> +
> +    logDirectory = mkOption {

I went with the approach above.
