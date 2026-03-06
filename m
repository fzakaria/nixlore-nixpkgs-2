From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lavalink: refactor
Date: Fri, 06 Mar 2026 01:35:58 +0000
Message-ID: <483466.rc2893285489@nixpkgs.nixlore.dev>
In-Reply-To: <483466.patch.21fb6c4fdabf@nixpkgs.nixlore.dev>
References: <483466@nixpkgs.nixlore.dev> <483466.patch.21fb6c4fdabf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483466#discussion_r2893285489
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260306013558.MYpw5zW6ZbBmQTCbqaAyzCi-8kt64wJ6SCF1t5QhVXo@z>

> diff --git a/nixos/modules/services/audio/lavalink.nix b/nixos/modules/services/audio/lavalink.nix
> @@ -81,111 +173,170 @@ in
> [...]
> +            default = 2333;
> +            example = 4567;
> +            description = ''
> +              The port that to bind to.
> +            '';
> +          };
> +
> +          http2.enabled = mkEnableOption "HTTP/2 support";

Shouldn't this be true by default?
