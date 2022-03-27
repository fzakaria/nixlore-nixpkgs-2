From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openconnect: Add NixOS module for declarative OpenConnect VPNs
Date: Sun, 27 Mar 2022 14:23:21 +0000
Message-ID: <165883.rc835915130@nixpkgs.nixlore.dev>
In-Reply-To: <165883.rc835910807@nixpkgs.nixlore.dev>
References: <165883@nixpkgs.nixlore.dev> <165883.rc835910807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165883#discussion_r835915130
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/openconnect.nix b/nixos/modules/services/networking/openconnect.nix
> @@ -0,0 +1,154 @@
> [...]
> +        example = ''
> +          # Set compression mode
> +          compression=stateless
> +
> +          no-http-keepalive
> +          no-dtls
> +        '';
> +        type = types.str;

Yeah, I don't think that non-KV pair options like `no-dtls` could be easily represented by Nix expressions
