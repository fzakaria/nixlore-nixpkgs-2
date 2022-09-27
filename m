From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add documentation for the pkgs.portableService tool
Date: Tue, 27 Sep 2022 23:13:07 +0000
Message-ID: <193081.rc981801783@nixpkgs.nixlore.dev>
In-Reply-To: <193081.patch.ee3721e16d1f@nixpkgs.nixlore.dev>
References: <193081@nixpkgs.nixlore.dev> <193081.patch.ee3721e16d1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193081#discussion_r981801783
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/images/portableservice.section.md b/doc/builders/images/portableservice.section.md
> @@ -0,0 +1,64 @@
> +# pkgs.portableService {#sec-pkgs-portableService}
> +
> +`pkgs.portableService` is a function to create **"portable service images"**,
> +as read-only, immutable, `squashfs` archives.
> +
> +systemd supports a concept of ["Portable Services"](https://systemd.io/PORTABLE_SERVICES/).
> +"Portable Services" are a delivery method for system services that uses two specific features of container management:

```suggestion
Portable Services are a delivery method for system services that uses two specific features of container management:
```
