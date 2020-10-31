From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/fossil-server: init
Date: Sat, 31 Oct 2020 14:04:00 +0000
Message-ID: <102221.rc515500406@nixpkgs.nixlore.dev>
In-Reply-To: <102221.rc515493190@nixpkgs.nixlore.dev>
References: <102221@nixpkgs.nixlore.dev> <102221.rc515493190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102221#discussion_r515500406
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/fossil-server.nix b/nixos/modules/services/development/fossil-server.nix
> @@ -0,0 +1,146 @@
> [...]
> +          Indicates that the input is coming through a reverse proxy
> +          that has already translated HTTPS into HTTP.
> +        '';
> +    };
> +
> +    jsmode = mkOption {
> +      type = types.str;
> +      default = "";

That's much cleaner, thanks - fixed
