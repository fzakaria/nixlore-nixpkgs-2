From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpgfrontend: init at 2.1.1
Date: Mon, 04 Mar 2024 03:43:49 +0000
Message-ID: <259832.rc1510557074@nixpkgs.nixlore.dev>
In-Reply-To: <259832.patch.b7e430c3ffc8@nixpkgs.nixlore.dev>
References: <259832@nixpkgs.nixlore.dev> <259832.patch.b7e430c3ffc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259832#discussion_r1510557074
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gpgfrontend/default.nix b/pkgs/applications/misc/gpgfrontend/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    cp -r release/gpgfrontend/var/empty/share $out/
> +    cp -r release/gpgfrontend/usr/share $out/
> +  '';
> +
> +  meta = with lib; {
> +    description = "GUI frontend for GnuPG";
> +    longDescription = ''
> +    GpgFrontend is a free, open-source, robust yet user-friendly, compact and cross-platform tool for OpenPGP encryption. It stands out as an exceptional GUI frontend for the modern GnuPG (gpg).

```suggestion
    GpgFrontend is a free, open-source, robust yet user-friendly,
    compact and cross-platform tool for OpenPGP encryption.
    It stands out as an exceptional GUI frontend for the modern
    GnuPG (gpg).
```
