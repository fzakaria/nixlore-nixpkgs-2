From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] banana-accounting: init at 10.0.12
Date: Tue, 28 Jun 2022 03:28:20 +0000
Message-ID: <179112.rc907995024@nixpkgs.nixlore.dev>
In-Reply-To: <179112.patch.fab54f268a8b@nixpkgs.nixlore.dev>
References: <179112@nixpkgs.nixlore.dev> <179112.patch.fab54f268a8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179112#discussion_r907995024
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/banana-accounting/default.nix b/pkgs/applications/office/banana-accounting/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "banana-accounting";
> +  version = "10.0.12";
> +
> +  srcs = fetchurl {
> +    url = "https://www.banana.ch/accounting/files/bananaplus/exe/bananaplus.tgz";

Just for info:
I have seen the download page, and indeed it does not version the file.
