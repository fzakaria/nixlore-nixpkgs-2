From: "jacg" <jacg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] banana-accounting: init at 10.0.12
Date: Sun, 21 Aug 2022 09:04:06 +0000
Message-ID: <179112.rc950812483@nixpkgs.nixlore.dev>
In-Reply-To: <179112.rc950770726@nixpkgs.nixlore.dev>
References: <179112@nixpkgs.nixlore.dev> <179112.rc950770726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179112#discussion_r950812483
X-GitHub-Login: jacg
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

Oh, I do like this!
