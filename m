From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] frr: support rpki
Date: Tue, 10 May 2022 23:50:29 +0000
Message-ID: <172122.rc869761089@nixpkgs.nixlore.dev>
In-Reply-To: <172122.rc867917335@nixpkgs.nixlore.dev>
References: <172122@nixpkgs.nixlore.dev> <172122.rc867917335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172122#discussion_r869761089
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/frr.nix b/nixos/modules/services/networking/frr.nix
> @@ -106,6 +106,14 @@ let
>            TCP Port to bind to for the VTY interface.
>          '';
>        };
> +
> +      extraOptions = mkOption {
> +          type = types.str;

Yeah... maybe `with types; listOf str;`.
