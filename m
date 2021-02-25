From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/plymouth: use bgrt theme
Date: Thu, 25 Feb 2021 20:21:22 +0000
Message-ID: <114000.rc583143733@nixpkgs.nixlore.dev>
In-Reply-To: <114000.patch.dd8805658ec2@nixpkgs.nixlore.dev>
References: <114000@nixpkgs.nixlore.dev> <114000.patch.dd8805658ec2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114000#discussion_r583143733
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/plymouth/default.nix b/pkgs/os-specific/linux/plymouth/default.nix
> @@ -1,64 +1,116 @@
> [...]
> +    rev = "c4ced2a2d70edea7fbb95274aa1d01d95928df1b";
> +    sha256 = "7CPuKMA0fTt8DBsaA4Td74kHT/O7PW8N3awP04nUnOI=";
>    };
>  
>    nativeBuildInputs = [
> -    autoreconfHook pkg-config libxslt docbook_xsl
> +    autoreconfHook
> +    docbook_xsl

Avoid alias

```suggestion
    docbook-xsl-nons
```
