From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openldap: Enable argon2 hash support by default
Date: Fri, 30 Apr 2021 11:02:53 +0000
Message-ID: <121082.rc623794442@nixpkgs.nixlore.dev>
In-Reply-To: <121082.rc622670675@nixpkgs.nixlore.dev>
References: <121082@nixpkgs.nixlore.dev> <121082.rc622670675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121082#discussion_r623794442
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openldap/default.nix b/pkgs/development/libraries/openldap/default.nix
> @@ -76,6 +80,7 @@ stdenv.mkDerivation rec {
>    postInstall = ''
>      make $installFlags install -C contrib/slapd-modules/passwd/sha2
>      make $installFlags install -C contrib/slapd-modules/passwd/pbkdf2
> +    make $installFlags install-lib -C contrib/slapd-modules/passwd/argon2
>      chmod +x "$out"/lib/*.{so,dylib}

Yeah it was. I am still curious why it is required.
