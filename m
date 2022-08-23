From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchurl: disallow specifying both `sha256` and `hash`
Date: Tue, 23 Aug 2022 15:11:33 +0000
Message-ID: <182953.rc952755773@nixpkgs.nixlore.dev>
In-Reply-To: <182953.rc952751073@nixpkgs.nixlore.dev>
References: <182953@nixpkgs.nixlore.dev> <182953.rc952751073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182953#discussion_r952755773
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/oci-cli/default.nix b/pkgs/tools/admin/oci-cli/default.nix
> @@ -22,6 +22,7 @@ let
>          src = oldAttrs.src.override {
>            inherit version;
>            sha256 = "b85d0567b8666149a93172712e68920734333c0ce7e89b78b3e987f71e5ed4f9";
> +          hash = "";

Thanks, now I moved this hunk to the correct commit.
