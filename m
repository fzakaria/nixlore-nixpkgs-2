From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/doc: Convert more articles to CommonMark
Date: Sat, 11 Sep 2021 18:27:33 +0000
Message-ID: <137082.rc706646731@nixpkgs.nixlore.dev>
In-Reply-To: <137082.patch.7fb52b1325a3@nixpkgs.nixlore.dev>
References: <137082@nixpkgs.nixlore.dev> <137082.patch.7fb52b1325a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137082#discussion_r706646731
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.chapter.md b/nixos/doc/manual/installation/installing.chapter.md
> @@ -0,0 +1,479 @@
> [...]
> +## Booting the system {#sec-installation-booting}
> +
> +NixOS can be installed on BIOS or UEFI systems. The procedure for a UEFI
> +installation is by and large the same as a BIOS installation. The
> +differences are mentioned in the steps that follow.
> +
> +The installation media can be burned to a CD, or now more commonly,
> +\"burned\" to a USB drive (see [](#sec-booting-from-usb)).

I don't think markdown needs escapes here:

```suggestion
"burned" to a USB drive (see [](#sec-booting-from-usb)).
```
