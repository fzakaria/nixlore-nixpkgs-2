From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Tue, 14 Feb 2023 14:27:44 +0000
Message-ID: <216245.rc1105896881@nixpkgs.nixlore.dev>
In-Reply-To: <216245.rc1105882069@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.rc1105882069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r1105896881
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/howdy.nix b/nixos/modules/services/security/howdy.nix
> @@ -0,0 +1,75 @@
> [...]
> +      certainty = mkOption {
> +        type = types.int;
> +        default = 4;
> +        description = mdDoc ''
> +          The certainty of the detected face belonging to the user of the
> +          account. On a scale from 1 to 10, values above 5 are not recommended.
> +        '';
> +      };

It seems to be float. Will fix.
