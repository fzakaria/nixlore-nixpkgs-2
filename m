From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roundcube: Added new option `maxAttachmentSize` to configure max attachment size
Date: Tue, 07 Jul 2020 23:23:18 +0000
Message-ID: <92329.rc451197507@nixpkgs.nixlore.dev>
In-Reply-To: <92329.rc450134212@nixpkgs.nixlore.dev>
References: <92329@nixpkgs.nixlore.dev> <92329.rc450134212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92329#discussion_r451197507
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/roundcube.nix b/nixos/modules/services/mail/roundcube.nix
> @@ -95,6 +95,14 @@ in
>        '';
>      };
>  
> +    maxAttachmentSize = mkOption {
> +      type = types.int;
> +      default = 18;
> +      description = ''
> +        The maximum attachment size in MB. Note: The value is not 100% accurate since rounducbe uses a percentage of php upload configuration.

I changed the description. Feel free to propose something else if you've some better ideas.
