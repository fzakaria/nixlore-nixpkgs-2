From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add OpenPrinting Printer Applications and support libraries (for PPD-less CUPS)
Date: Fri, 20 Jan 2023 23:54:14 +0000
Message-ID: <211615.rc1083145072@nixpkgs.nixlore.dev>
In-Reply-To: <211615.rc1082845656@nixpkgs.nixlore.dev>
References: <211615@nixpkgs.nixlore.dev> <211615.rc1082845656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211615#discussion_r1083145072
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/printing/braille-printer-app/default.nix b/pkgs/applications/printing/braille-printer-app/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "braille-printer-app";
> +  version = "2.0b1";
> +
> +  src = fetchFromGitHub {
> +    owner = "OpenPrinting";
> +    repo = "${pname}";

resolved in rebased commits
