From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/formats: fix #133802
Date: Sat, 14 Aug 2021 21:40:38 +0000
Message-ID: <133807.rc688995007@nixpkgs.nixlore.dev>
In-Reply-To: <133807.patch.776c94dd2d7e@nixpkgs.nixlore.dev>
References: <133807@nixpkgs.nixlore.dev> <133807.patch.776c94dd2d7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133807#discussion_r688995007
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
> @@ -229,3 +229,5 @@ To be able to access the web UI this port needs to be opened in the firewall.
>  - Zfs: `latestCompatibleLinuxPackages` is now exported on the zfs package. One can use `boot.kernelPackages = config.boot.zfs.package.latestCompatibleLinuxPackages;` to always track the latest compatible kernel with a given version of zfs.
>  
>  - Nginx will use the value of `sslTrustedCertificate` if provided for a virtual host, even if `enableACME` is set. This is useful for providers not using the same certificate to sign OCSP responses and server certificates.
> +
> +- `lib.formats.yaml`'s `generate` will generate the well known YAML instead of JSON.

```suggestion
- `lib.formats.yaml`'s `generate` will not generate JSON anymore, but instead use more of the YAML-specific syntax.
```
