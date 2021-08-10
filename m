From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krb5: 1.18 -> 1.19.2
Date: Tue, 10 Aug 2021 20:58:19 +0000
Message-ID: <111945.rc686317556@nixpkgs.nixlore.dev>
In-Reply-To: <111945.patch.36c59877d340@nixpkgs.nixlore.dev>
References: <111945@nixpkgs.nixlore.dev> <111945.patch.36c59877d340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111945#discussion_r686317556
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kerberos/krb5.nix b/pkgs/development/libraries/kerberos/krb5.nix
> @@ -19,23 +19,14 @@ in
> [...]
>  
> -  patches = optionals stdenv.hostPlatform.isMusl [
> -    # TODO: Remove with next release > 1.18
> -    # Patches to fix musl build with 1.18.
> -    # Not using `fetchpatch` for these for now to avoid infinite recursion
> -    # errors in downstream projects (unclear if it's a nixpkgs issue so far).
> -    ./krb5-Fix-Linux-build-error-with-musl-libc.patch
> -    ./krb5-Fix-typo-in-musl-build-fix.patch

Please delete the patches.
