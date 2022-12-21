From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequoia-chameleon-gnupg: init at 0.1.1
Date: Wed, 21 Dec 2022 07:58:48 +0000
Message-ID: <206997.rc1054079536@nixpkgs.nixlore.dev>
In-Reply-To: <206997.patch.eb96c7ab4387@nixpkgs.nixlore.dev>
References: <206997@nixpkgs.nixlore.dev> <206997.patch.eb96c7ab4387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206997#discussion_r1054079536
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sequoia-chameleon-gnupg/default.nix b/pkgs/tools/security/sequoia-chameleon-gnupg/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  buildInputs = [ nettle ];
> +
> +  # gpgconf: error creating socket directory
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Sequoia's reimplementation of the GnuPG interface";
> +    homepage = "https://sequoia-pgp.org/";

Maybe be a bit more specific?

```suggestion
    homepage = "https://gitlab.com/sequoia-pgp/sequoia-chameleon-gnupg";
```
