From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Xorg.libXaw3d removal
Date: Sun, 09 Oct 2022 16:38:57 +0000
Message-ID: <195254.rc990810708@nixpkgs.nixlore.dev>
In-Reply-To: <195254@nixpkgs.nixlore.dev>
References: <195254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195254#discussion_r990810708
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1151,6 +1151,7 @@ mapAliases ({
>    tex-gyre-termes-math = throw "'tex-gyre-termes-math' has been renamed to/replaced by 'tex-gyre-math.termes'"; # Converted to throw 2022-02-22
>    textadept11 = textadept; # Added 2022-06-07
>    tftp_hpa = throw "'tftp_hpa' has been renamed to/replaced by 'tftp-hpa'"; # Converted to throw 2022-02-22
> +  timedoctor = throw "'timedoctor' has been removed from nixpkgs"; # Added 2021-06-20

Is this the date that this package was added to nixpkgs? I think the date in there is the date where the package is added to aliases.
