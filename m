From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asn1c: re-init at 0.9.28
Date: Thu, 29 Dec 2022 15:02:50 +0000
Message-ID: <207909.rc1059001268@nixpkgs.nixlore.dev>
In-Reply-To: <207909.patch.65902d647ca8@nixpkgs.nixlore.dev>
References: <207909@nixpkgs.nixlore.dev> <207909.patch.65902d647ca8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207909#discussion_r1059001268
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/asn1c/default.nix b/pkgs/development/compilers/asn1c/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    homepage = "http://lionet.info/asn1c/compiler.html";
> +    description = "Open Source ASN.1 Compiler";
> +    license = licenses.bsd2;
> +    platforms = platforms.all;

```suggestion
    platforms = platforms.unix;
```
