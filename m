From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pleroma-otp: init at 2.2.2
Date: Sun, 22 Nov 2020 18:45:31 +0000
Message-ID: <103138.rc528387632@nixpkgs.nixlore.dev>
In-Reply-To: <103138.patch.231c5a576a95@nixpkgs.nixlore.dev>
References: <103138@nixpkgs.nixlore.dev> <103138.patch.231c5a576a95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103138#discussion_r528387632
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pleroma.nix b/nixos/modules/services/networking/pleroma.nix
> @@ -0,0 +1,137 @@
> [...]
> +        readOnly = true;
> +        description = "Directory where the pleroma service will save the uploads and static files.";
> +      };
> +
> +      configs = mkOption {
> +        type = with types; listOf str;
> +        description = ''
> +          Pleroma public configuration.

Would it make sense to link to upstream documentation here? Note: I've never deployed any services in this language...
