From: "jappeace" <jappeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keter: init at 2.0.1
Date: Wed, 17 Aug 2022 10:18:23 +0000
Message-ID: <162484.rc947748201@nixpkgs.nixlore.dev>
In-Reply-To: <162484.rc936719516@nixpkgs.nixlore.dev>
References: <162484@nixpkgs.nixlore.dev> <162484.rc936719516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162484#discussion_r947748201
X-GitHub-Login: jappeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/keter/default.nix b/nixos/modules/services/web-servers/keter/default.nix
> @@ -0,0 +1,163 @@
> [...]
> +        description = ''The executable to be run'';
> +      };
> +
> +      domain = lib.mkOption {
> +        type = lib.types.str;
> +        default = "example.com";
> +        description = ''The domain keter will bind to'';
> +      };

I `s/''/"` all single line ones.
