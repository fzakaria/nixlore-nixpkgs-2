From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] visidata: add missing deps, enable tests
Date: Wed, 16 Jun 2021 01:55:09 +0000
Message-ID: <127024.rc652288911@nixpkgs.nixlore.dev>
In-Reply-To: <127024.rc652287175@nixpkgs.nixlore.dev>
References: <127024@nixpkgs.nixlore.dev> <127024.rc652287175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127024#discussion_r652288911
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/visidata/default.nix b/pkgs/applications/misc/visidata/default.nix
> @@ -2,15 +2,23 @@
> [...]
> +, pdfminer
> +, vobject
> +, tabulate
> +, wcwidth
> +, zstandard
>  , setuptools
> +, git
>  , withPcap ? true, dpkt ? null, dnslib ? null

Fixed and amended :+1:
