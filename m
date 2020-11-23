From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lc3tools: init at 0.12
Date: Mon, 23 Nov 2020 08:16:32 +0000
Message-ID: <104450.rc528527606@nixpkgs.nixlore.dev>
In-Reply-To: <104450.patch.2ed27dc1a11a@nixpkgs.nixlore.dev>
References: <104450@nixpkgs.nixlore.dev> <104450.patch.2ed27dc1a11a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104450#discussion_r528527606
X-GitHub-Login: SuperSandro2000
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

Is there any URL which uses the version? Otherwise auto updates do not work.
