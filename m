From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] passwdqc: init at 2.0.3
Date: Tue, 17 Oct 2023 08:35:11 +0000
Message-ID: <260903.rc1361735104@nixpkgs.nixlore.dev>
In-Reply-To: <260903.patch.7d002329524f@nixpkgs.nixlore.dev>
References: <260903@nixpkgs.nixlore.dev> <260903.patch.7d002329524f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260903#discussion_r1361735104
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/passwdqc/package.nix b/pkgs/by-name/pa/passwdqc/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    "DESTDIR=$(out)"
> +    "BINDIR=/bin"
> +    "DEVEL_LIBDIR=/lib"
> +    "INCLUDEDIR=/include"
> +  ];
> +
> +  meta = with lib; {
> +    description = "password/passphrase strength checking and enforcement";

nit

```suggestion
    description = "Password/passphrase strength checking and enforcement";
```
