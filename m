From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] looking-glass-client: B1 -> B2
Date: Tue, 27 Oct 2020 06:48:53 +0000
Message-ID: <101820.rc512449995@nixpkgs.nixlore.dev>
In-Reply-To: <101820.patch.56fb786f8239@nixpkgs.nixlore.dev>
References: <101820@nixpkgs.nixlore.dev> <101820.patch.56fb786f8239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101820#discussion_r512449995
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/looking-glass-client/default.nix b/pkgs/applications/virtualization/looking-glass-client/default.nix
> @@ -41,9 +39,9 @@ stdenv.mkDerivation rec {
>        step required to move away from dual booting with other operating systems
>        for legacy programs that require high performance graphics.
>      '';
> -    homepage = "https://looking-glass.hostfission.com/";
> +    homepage = https://looking-glass.hostfission.com/;

```suggestion
    homepage = "https://looking-glass.io/";
```
The website seems to be moved. Also, the unquoted URL is discouraged as per [RFC 45](https://github.com/NixOS/rfcs/blob/master/rfcs/0045-deprecate-url-syntax.md).
