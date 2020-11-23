From: "anna328p" <anna328p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lc3tools: init at 0.12
Date: Mon, 23 Nov 2020 20:07:14 +0000
Message-ID: <104450.rc528965749@nixpkgs.nixlore.dev>
In-Reply-To: <104450.rc528527606@nixpkgs.nixlore.dev>
References: <104450@nixpkgs.nixlore.dev> <104450.rc528527606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104450#discussion_r528965749
X-GitHub-Login: anna328p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/lc3tools/default.nix b/pkgs/development/tools/lc3tools/default.nix
> @@ -0,0 +1,34 @@
> +{ stdenv, fetchurl, unzip, flex, tk, ncurses, readline }:
> +
> +stdenv.mkDerivation {
> +  pname = "lc3tools";
> +  version = "0.12";
> +
> +  src = fetchurl {
> +    url = "https://highered.mheducation.com/sites/dl/free/0072467509/104652/lc3tools_v12.zip";

There hasn't been an update since 2008. I can potentially ask Lumetta for newer source (he's my professor).
