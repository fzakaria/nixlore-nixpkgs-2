From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plik: init at 1.3.1
Date: Sat, 14 Nov 2020 09:06:38 +0000
Message-ID: <103705.rc523397130@nixpkgs.nixlore.dev>
In-Reply-To: <103705.rc523336879@nixpkgs.nixlore.dev>
References: <103705@nixpkgs.nixlore.dev> <103705.rc523336879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103705#discussion_r523397130
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/plikd.nix b/nixos/modules/services/misc/plikd.nix
> @@ -0,0 +1,84 @@
> [...]
> +        description = "User account under which Plikd runs.";
> +      };
> +
> +      settings = mkOption {
> +        type = format.type;
> +        default = {
> +          ListenPort    = 8080;
> +          ListenAddress = "0.0.0.0";

Good point I switch it to localhost
