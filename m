From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pleroma-otp: init at 2.2.2
Date: Sun, 22 Nov 2020 22:05:41 +0000
Message-ID: <103138.rc528411908@nixpkgs.nixlore.dev>
In-Reply-To: <103138.rc528387632@nixpkgs.nixlore.dev>
References: <103138@nixpkgs.nixlore.dev> <103138.rc528387632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103138#discussion_r528411908
X-GitHub-Login: picnoir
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

:+1:

I added a link to the upstream documentation in the manual pleroma entry. I also added a small note to this NixOS option inviting the user to read the NixOS manual relevant section.
