From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpgme: add patch for Python 3.10 support
Date: Sat, 19 Feb 2022 03:00:59 +0000
Message-ID: <155384.rc810437745@nixpkgs.nixlore.dev>
In-Reply-To: <155384.patch.1340607f3dd6@nixpkgs.nixlore.dev>
References: <155384@nixpkgs.nixlore.dev> <155384.patch.1340607f3dd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155384#discussion_r810437745
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gpgme/default.nix b/pkgs/development/libraries/gpgme/default.nix
> @@ -31,22 +42,50 @@ stdenv.mkDerivation rec {
>        url = "https://lists.gnupg.org/pipermail/gnupg-devel/attachments/20200415/f7be62d1/attachment.obj";
>        sha256 = "00d4sxq63601lzdp2ha1i8fvybh7dzih4531jh8bx07fab3sw65g";
>      })
> +    # Support for Python 3.10, https://dev.gnupg.org/D545
> +    (fetchpatch {
> +      name = "support-python-310.patch";
> +      url = "https://files.gnupg.net/file/data/vmjjll5eo6dfyqbyij4r/PHID-FILE-7ogk7dr565ogbttuhxdu/D545.diff";

```suggestion
      url = "https://files.gnupg.net/file/data/kgt6y6sr2bro2xn25el5/PHID-FILE-hv7padcssgczan7xa6la/D545.diff";
```
