From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mpdscribble: init
Date: Wed, 23 Dec 2020 20:42:17 +0000
Message-ID: <97553.rc548220230@nixpkgs.nixlore.dev>
In-Reply-To: <97553.patch.59bd4c1feab3@nixpkgs.nixlore.dev>
References: <97553@nixpkgs.nixlore.dev> <97553.patch.59bd4c1feab3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97553#discussion_r548220230
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mpdscribble.nix b/nixos/modules/services/audio/mpdscribble.nix
> @@ -0,0 +1,236 @@
> [...]
> +              '';
> +            };
> +            passwordFile = mkOption {
> +              type = types.nullOr types.str;
> +              description =
> +                "File containing the password, either as MD5SUM or cleartext.";
> +            };
> +            journal = mkOption {

Since you are using `DynamicUser` letting the sysadmin specify the value for this option doesn't provide any value at all, does it?
