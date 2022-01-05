From: "yl3dy" <yl3dy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thunderbird-sequoia: init 91.4.1+1.2.1
Date: Wed, 05 Jan 2022 18:36:22 +0000
Message-ID: <153590.rc779050298@nixpkgs.nixlore.dev>
In-Reply-To: <153590.patch.afb9ca6df4a6@nixpkgs.nixlore.dev>
References: <153590@nixpkgs.nixlore.dev> <153590.patch.afb9ca6df4a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153590#discussion_r779050298
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/thunderbird/sequoia.nix b/pkgs/applications/networking/mailreaders/thunderbird/sequoia.nix
> @@ -0,0 +1,43 @@
> [...]
> +      description = "Thunderbird with the Sequoia OpenPGP backend";
> +      homepage = "https://gitlab.com/sequoia-pgp/sequoia-octopus-librnp";
> +      license = old.meta.license;
> +      maintainers = with maintainers; [ puzzlewolf ];
> +    };
> +
> +    buildCommand = ''
> +      set -euo pipefail

I think these settings are already present during any build, so it's better to remove this line.
