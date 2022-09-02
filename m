From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ntfy-sh: init module
Date: Fri, 02 Sep 2022 13:57:16 +0000
Message-ID: <189269.rc961708059@nixpkgs.nixlore.dev>
In-Reply-To: <189269.rc960635375@nixpkgs.nixlore.dev>
References: <189269@nixpkgs.nixlore.dev> <189269.rc960635375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189269#discussion_r961708059
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ntfy-sh.nix b/nixos/modules/services/misc/ntfy-sh.nix
> @@ -0,0 +1,54 @@
> [...]
> +          type = types.str;
> +          default = "";
> +          description = "Public facing base URL of the service.";
> +          example = "https://ntfy.sh";
> +        };
> +      };
> +
> +      default = { };

Yes, if no settings are given, the server will simply listen on :80
