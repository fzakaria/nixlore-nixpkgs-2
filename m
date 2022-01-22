From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p11-kit: 0.24.0 -> 0.24.1
Date: Sat, 22 Jan 2022 11:12:09 +0000
Message-ID: <155523.rc790131752@nixpkgs.nixlore.dev>
In-Reply-To: <155523.rc790094069@nixpkgs.nixlore.dev>
References: <155523@nixpkgs.nixlore.dev> <155523.rc790094069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155523#discussion_r790131752
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/p11-kit/default.nix b/pkgs/development/libraries/p11-kit/default.nix
> @@ -1,34 +1,61 @@
> [...]
>    # to link against for the target platform.
> -  # hence, libtasn1 is required in both native and build inputs.
> -  nativeBuildInputs = [ autoreconfHook pkg-config which libtasn1 ];
> -  buildInputs = [ gettext libffi libiconv libtasn1 ];
> +  # Hence, libtasn1 is required in both native and build inputs.
> +  nativeBuildInputs = [
> +    autoreconfHook
> +    docbook_xsl

Corrected to use `docbook-xsl-nons`
