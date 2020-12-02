From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pfsshell: init at 1.1.1
Date: Wed, 02 Dec 2020 00:32:59 +0000
Message-ID: <101248.rc533814766@nixpkgs.nixlore.dev>
In-Reply-To: <101248.patch.41bded79e700@nixpkgs.nixlore.dev>
References: <101248@nixpkgs.nixlore.dev> <101248.patch.41bded79e700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101248#discussion_r533814766
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pfsshell/default.nix b/pkgs/tools/misc/pfsshell/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  meta = with stdenv.lib; {
> +    inherit (src.meta) homepage;
> +    description = "PFS (PlayStation File System) shell for POSIX-based systems";
> +    platforms = platforms.unix;
> +    license = with licenses; [
> +      gpl2Only # the pfsshell software itself
> +      aflv20    # APA, PFS, and iomanX libraries which are compiled together with this package

Either with our without v otherwise it wont work.
