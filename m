From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-to-pgp: init at 1.0.0
Date: Mon, 01 Feb 2021 11:47:50 +0000
Message-ID: <111543.rc567763173@nixpkgs.nixlore.dev>
In-Reply-To: <111543.patch.0d7fbbe1d6df@nixpkgs.nixlore.dev>
References: <111543@nixpkgs.nixlore.dev> <111543.patch.0d7fbbe1d6df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111543#discussion_r567763173
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ssh-to-pgp/default.nix b/pkgs/tools/security/ssh-to-pgp/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    description = "Convert ssh private keys to PGP";
> +    homepage = "https://github.com/Mic92/ssh-to-pgp";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ mic92 ];
> +    platforms = platforms.unix;

This is set by buildGoModule to the correct value.
