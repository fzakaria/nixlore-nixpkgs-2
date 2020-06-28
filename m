From: "bmilanov" <bmilanov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nxpmicro-mfgtools: init at 1.3.191
Date: Sun, 28 Jun 2020 14:09:03 +0000
Message-ID: <91634.rc446655696@nixpkgs.nixlore.dev>
In-Reply-To: <91634.rc446552502@nixpkgs.nixlore.dev>
References: <91634@nixpkgs.nixlore.dev> <91634.rc446552502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91634#discussion_r446655696
X-GitHub-Login: bmilanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/nxpmicro-mfgtools/default.nix b/pkgs/applications/science/electronics/nxpmicro-mfgtools/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name    = "nxpmicro-mfgtools-1.3.191";
> +  version = "uuu_1.3.191";
> +
> +  meta = with stdenv.lib; {
> +    description = "uuu (Universal Update Utility), mfgtools 3.0";

I wonder if it's better to get the contents of the long description in this field. Then think about what to add in the long description itself.
