From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cups-pdf(-to-pdf): init
Date: Wed, 19 Oct 2022 21:38:06 +0000
Message-ID: <182360.rc999956859@nixpkgs.nixlore.dev>
In-Reply-To: <182360.patch.85aeeac28dea@nixpkgs.nixlore.dev>
References: <182360@nixpkgs.nixlore.dev> <182360.patch.85aeeac28dea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182360#discussion_r999956859
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/cups-pdf-to-pdf/default.nix b/pkgs/misc/cups/drivers/cups-pdf-to-pdf/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  pname = "cups-pdf-to-pdf";
> +  version = "unstable-2021-12-22";
> +
> +  src = fetchFromGitHub {
> +    owner = "alexivkin";
> +    repo = "CUPS-PDF-to-PDF";
> +    rev = "c14428c2ca8e95371daad7db6d11c84046b1a2d4";
> +    hash = "sha512-FP+GGq3hVAXrLzidAsp3Q1WNzZxrIDaQHN36+RTu1W09FlOfZnIVdw/uJHBMWSm03HIBPSwQmpmpW8KqRv6izQ==";

Please use the standard sha256
