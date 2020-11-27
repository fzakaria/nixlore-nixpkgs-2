From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pfsshell: init at 1.1.1
Date: Fri, 27 Nov 2020 01:41:17 +0000
Message-ID: <101248.rc531317672@nixpkgs.nixlore.dev>
In-Reply-To: <101248.patch.41bded79e700@nixpkgs.nixlore.dev>
References: <101248@nixpkgs.nixlore.dev> <101248.patch.41bded79e700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101248#discussion_r531317672
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pfsshell/default.nix b/pkgs/tools/misc/pfsshell/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  #   cc1: error: '-Wformat-security' ignored without '-Wformat' [-Werror=format-security]
> +  hardeningDisable = [ "format" ];
> +
> +  meta = with stdenv.lib; {
> +    inherit (src.meta) homepage;
> +    description = "PFS (PlayStation File System) shell for POSIX-based systems";
> +    platforms = platforms.unix;
> +    license = licenses.gpl2Only; #The APA, PFS, and iomanX libraries are licensed under the The Academic Free License version 2.

Would you be so kind and add those licenses to here and maybe nixpkgs?
