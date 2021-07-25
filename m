From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/minidlna: convert to structural settings
Date: Sun, 25 Jul 2021 13:16:34 +0000
Message-ID: <131261.rc676145235@nixpkgs.nixlore.dev>
In-Reply-To: <131261.patch.7113eb557455@nixpkgs.nixlore.dev>
References: <131261@nixpkgs.nixlore.dev> <131261.patch.7113eb557455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131261#discussion_r676145235
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/minidlna.nix b/nixos/modules/services/networking/minidlna.nix
> @@ -108,6 +108,31 @@ in
> [...]
> +      example = "yes";
> +      description =
> +        ''
> +          Wheather to enable inotify monitoring to automatically discover new files.
> +        '';
> +    };
> +
> +    services.minidlna.databaseDir = mkOption {

Same as above.
