From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ical2org: remove
Date: Thu, 02 Jun 2022 12:24:07 +0000
Message-ID: <175927.rc887891101@nixpkgs.nixlore.dev>
In-Reply-To: <175927.patch.44891c51c621@nixpkgs.nixlore.dev>
References: <175927@nixpkgs.nixlore.dev> <175927.patch.44891c51c621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175927#discussion_r887891101
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -573,6 +573,7 @@ mapAliases ({
>  
>    iana_etc = throw "'iana_etc' has been renamed to/replaced by 'iana-etc'"; # Converted to throw 2022-02-22
>    iasl = throw "iasl has been removed, use acpica-tools instead"; # Added 2021-08-08
> +  ical2org = throw "tewisay has been dropped due to the lack of maintanence from upstream since 2018"; # Added 2022-06-02

Drive-by comment: `tewisay` -> `ical2org` in the message.
