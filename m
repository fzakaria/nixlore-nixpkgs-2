From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs-lib: Implement settings format for EDN
Date: Fri, 06 Nov 2026 05:08:46 +0000
Message-ID: <197096.rc4489246406@nixpkgs.nixlore.dev>
In-Reply-To: <197096.patch.3b6f179d362e@nixpkgs.nixlore.dev>
References: <197096@nixpkgs.nixlore.dev> <197096.patch.3b6f179d362e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197096#discussion_r4489246406
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats/edn/default.nix b/pkgs/pkgs-lib/formats/edn/default.nix
> @@ -0,0 +1,274 @@
> +{
> +  lib,
> +  pkgs,
> +  ...
> +}:
> +/*
> +   For configurations using [EDN].

EDN vs. edn. Acronyms are meant to be uppercase in English by convention, but the author has stylized it as “edn” <https://github.com/edn-format/edn> (as programmers hate uppercase). I believe it should either all be ”EDN” or “edn” consistently (never “Edn”).
