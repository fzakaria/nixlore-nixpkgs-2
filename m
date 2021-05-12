From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krb5: 1.18 -> 1.19.2
Date: Wed, 12 May 2021 23:34:53 +0000
Message-ID: <111945.rc631469502@nixpkgs.nixlore.dev>
In-Reply-To: <111945.rc631416332@nixpkgs.nixlore.dev>
References: <111945@nixpkgs.nixlore.dev> <111945.rc631416332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111945#discussion_r631469502
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kerberos/krb5.nix b/pkgs/development/libraries/kerberos/krb5.nix
> @@ -19,17 +19,17 @@ in
> [...]
>    patches = optionals stdenv.hostPlatform.isMusl [
> -    # TODO: Remove with next release > 1.18
> -    # Patches to fix musl build with 1.18.
> +    # TODO: Remove with next release > 1.19
> +    # Patches to fix musl build with 1.19.
>      # Not using `fetchpatch` for these for now to avoid infinite recursion
>      # errors in downstream projects (unclear if it's a nixpkgs issue so far).
>      ./krb5-Fix-Linux-build-error-with-musl-libc.patch

Yes, both patches linked in https://github.com/krb5/krb5/commit/bf5953c549a6d279977df69ffe89b2ba51460eaf#r38184200 are in the 1.19 release (can be checked by clicking their commits and looking at their tags).
